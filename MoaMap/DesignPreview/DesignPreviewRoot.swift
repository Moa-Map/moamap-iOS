import SwiftUI

/// 디자이너가 Figma 시안을 실기기에서 확인하는 화면. 이 브랜치의 빌드는 앱을 켜면 이 화면만 뜬다.
struct DesignPreviewRoot: View {
    @State private var settings = TextureSettings()
    @State private var scroll = PreviewScrollTracker()
    @State private var tab = PreviewNavTab.map
    @State private var isPanelOpen = false

    private static let fontsRegistered: Void = PreviewFont.registerIfNeeded()

    init() {
        _ = Self.fontsRegistered
    }

    var body: some View {
        GeometryReader { proxy in
            let layout = PreviewLayout(proxy: proxy)
            ZStack(alignment: .top) {
                PreviewColor.paperBase

                ForEach([PreviewNavTab.map, .log]) { page in
                    pageScroll(page, layout: layout)
                        .opacity(page == tab ? 1 : 0)
                        .allowsHitTesting(page == tab)
                        .accessibilityHidden(page != tab)
                }

                // Figma 에는 없는 요소: 스크롤된 콘텐츠가 상태바 아이콘과 겹치지 않도록 바탕색을 살짝 깐다.
                LinearGradient(
                    stops: [
                        .init(color: PreviewColor.paperBase.opacity(0.92), location: 0),
                        .init(color: PreviewColor.paperBase.opacity(0.6), location: 0.6),
                        .init(color: PreviewColor.paperBase.opacity(0), location: 1),
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .frame(height: layout.safeTop + 16)
                .allowsHitTesting(false)

                VStack(spacing: 0) {
                    Spacer(minLength: 0)
                    if isPanelOpen {
                        TextureControlPanel(settings: settings) { isPanelOpen = false }
                            .padding(.bottom, 88 - 20 - PreviewLayout.navigationHeight)
                            .transition(.offset(y: 120).combined(with: .opacity))
                    }
                    navigationBar(layout: layout)
                        .padding(.horizontal, 20)
                        .padding(.bottom, layout.safeBottom + 20)
                }
            }
            .frame(width: layout.viewport.width, height: layout.viewport.height)
            .coordinateSpace(.named(PreviewLayout.space))
            .animation(.easeOut(duration: 0.25), value: isPanelOpen)
            .ignoresSafeArea()
        }
        .preferredColorScheme(.light)
    }

    private func pageScroll(_ page: PreviewNavTab, layout: PreviewLayout) -> some View {
        ScrollView {
            PreviewPage(page: page, layout: layout, settings: settings) { isPanelOpen.toggle() }
                .onGeometryChange(for: CGFloat.self) { $0.frame(in: .named(PreviewLayout.space)).minY } action: {
                    scroll.contentMinY[page] = $0
                }
        }
        .scrollIndicators(.hidden)
        .ignoresSafeArea()
    }

    private func navigationBar(layout: PreviewLayout) -> some View {
        PreviewNavigationBar(selected: tab) { selected in
            // 홈/프로필은 Figma 시안이 없어서 지도·로그만 전환
            if selected == .map || selected == .log { tab = selected }
        } backdrop: {
            NavigationBackdrop(page: tab, layout: layout, settings: settings, scroll: scroll)
        }
        .onGeometryChange(for: CGRect.self) { $0.frame(in: .named(PreviewLayout.space)) } action: {
            scroll.navigationFrame = $0
        }
    }
}

/// 화면 크기와 시스템 영역. 질감 배율과 여백은 화면 전체(상태바·홈 인디케이터 포함) 기준이다.
struct PreviewLayout {
    nonisolated static let space = "designPreviewRoot"
    /// 패딩 4 + 버튼 패딩 12 + 아이콘 24 + 12 + 4
    static let navigationHeight: CGFloat = 56

    let viewport: CGSize
    let safeTop: CGFloat
    let safeBottom: CGFloat

    init(proxy: GeometryProxy) {
        let insets = proxy.safeAreaInsets
        viewport = CGSize(
            width: proxy.size.width + insets.leading + insets.trailing,
            height: proxy.size.height + insets.top + insets.bottom
        )
        safeTop = insets.top
        safeBottom = insets.bottom
    }

    /// 내비게이션(56) + 하단 여백(20) + 여유(24) + 홈 인디케이터
    var bottomPadding: CGFloat { 100 + safeBottom }
}

/// 스크롤 위치는 내비게이션 블러만 쓴다. 따로 두어 스크롤할 때 화면 전체가 다시 그려지지 않게 한다.
@MainActor @Observable
final class PreviewScrollTracker {
    var contentMinY: [PreviewNavTab: CGFloat] = [:]
    var navigationFrame: CGRect = .zero
}

/// 스크롤 콘텐츠 한 장. 질감을 콘텐츠 배경으로 깔아 콘텐츠와 함께 움직인다.
private struct PreviewPage: View {
    let page: PreviewNavTab
    let layout: PreviewLayout
    let settings: TextureSettings
    let onTextureButton: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            Color.clear.frame(height: layout.safeTop)
            switch page {
            case .log: LogPreviewScreen(onTextureButton: onTextureButton)
            default: MyMapPreviewScreen(onTextureButton: onTextureButton)
            }
            Color.clear.frame(height: layout.bottomPadding)
        }
        .frame(width: layout.viewport.width)
        .background(alignment: .topLeading) {
            GeometryReader { content in
                let overscroll = layout.viewport.height
                PaperTextureLayer(
                    settings: settings,
                    viewport: layout.viewport,
                    area: -overscroll...(content.size.height + overscroll)
                )
                .offset(y: -overscroll)
            }
        }
    }
}

/// CSS `backdrop-filter: blur(10)` 대응. 내비게이션 뒤에 있는 화면을 같은 자리에 한 번 더 그려 블러한다.
private struct NavigationBackdrop: View {
    let page: PreviewNavTab
    let layout: PreviewLayout
    let settings: TextureSettings
    let scroll: PreviewScrollTracker

    var body: some View {
        let frame = scroll.navigationFrame
        PreviewPage(page: page, layout: layout, settings: settings) {}
            .fixedSize(horizontal: false, vertical: true)
            .offset(x: -frame.minX, y: (scroll.contentMinY[page] ?? 0) - frame.minY)
            .frame(width: frame.width, height: frame.height, alignment: .topLeading)
            .clipped()
            .blur(radius: 10, opaque: true)
            .allowsHitTesting(false)
            .accessibilityHidden(true)
    }
}
