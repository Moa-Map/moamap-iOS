import SwiftUI

extension Color {
    /// 시안의 제목 색. 토큰에 없다.
    static let onboardingTitle = Color(argb: 0xFF1A_1C1E)
}

/// 첫 화면을 뺀 온보딩 화면의 틀. 상단 바와 `header` · `footer` 는 고정이고 `content` 만 스크롤된다.
struct OnboardingScaffold<Header: View, Content: View, Footer: View>: View {
    /// 상단 바 가운데 제목.
    var title: String?
    let onBack: () -> Void
    /// 없으면 「건너뛰기」가 나오지 않는다.
    var onSkip: (() -> Void)?
    @ViewBuilder let header: Header
    @ViewBuilder let content: Content
    @ViewBuilder let footer: Footer

    var body: some View {
        VStack(spacing: 0) {
            OnboardingTopBar(title: title, onBack: onBack, onSkip: onSkip)
                .padding(.top, 20)
                // 고양이 그림이 상단 바까지 올라온다. 버튼이 그림 위에 있어야 한다.
                .zIndex(1)
            header
            ScrollView {
                content
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 20)
                    .padding(.bottom, 20)
            }
            .scrollBounceBehavior(.basedOnSize)
            footer
        }
        .background { SwipeBackEnabler() }
        .background { OnboardingBackground() }
        .toolbar(.hidden, for: .navigationBar)
        .accessibilityAction(.escape, onBack)
    }
}

/// 화면 아래 큰 버튼. 시안은 화면 바닥에서 48, 홈 인디케이터 영역(34)에서 14 띄운다.
struct OnboardingBottomButton: View {
    let title: String
    let action: () -> Void

    var body: some View {
        MoaMapButton(title: title, fillsWidth: true, action: action)
            .padding(.horizontal, 20)
            .padding(.bottom, 14)
    }
}

struct OnboardingBackground: View {
    var body: some View {
        // 시안 전용 바탕색이라 토큰에 없다.
        Color(argb: 0xFFE9_EBED)
            .overlay {
                Image(decorative: "bg-paper")
                    .resizable()
                    .scaledToFill()
                    .opacity(0.4)
            }
            .clipped()
            .ignoresSafeArea()
    }
}

private struct OnboardingTopBar: View {
    let title: String?
    let onBack: () -> Void
    let onSkip: (() -> Void)?
    @Environment(\.moaColors) private var colors
    @Environment(\.moaTypography) private var typography

    private let titleInset: CGFloat = 70

    var body: some View {
        HStack {
            Button(action: onBack) {
                Image(.iconArrowLeft)
                    .resizable()
                    .frame(width: 24, height: 24)
                    .foregroundStyle(colors.textNormal)
                    .frame(width: 44, height: 44)
                    .moaFloatingBackground(in: Circle())
                    .contentShape(Circle())
            }
            .accessibilityLabel(A11yLabel.back)
            Spacer()
            if let onSkip {
                Button(action: onSkip) {
                    Text("건너뛰기")
                        .moaTextStyle(typography.button3)
                        .foregroundStyle(colors.textAssistive)
                        .contentShape(MinimumTapArea())
                }
            }
        }
        .buttonStyle(.plain)
        .padding(.leading, 18)
        .padding(.trailing, 20)
        .frame(minHeight: 52)
        .overlay {
            if let title {
                Text(title)
                    .moaTextStyle(typography.title2)
                    .foregroundStyle(colors.textNormal)
                    .lineLimit(1)
                    .minimumScaleFactor(0.5)
                    .accessibilityAddTraits(.isHeader)
                    // 뒤로가기 버튼이 차지하는 폭만큼 양쪽을 비워 가운데를 지킨다.
                    .padding(.horizontal, titleInset)
            }
        }
    }
}

#Preview("온보딩 틀") {
    OnboardingScaffold(onBack: {}, onSkip: {}) {
        EmptyView()
    } content: {
        Text("내용")
    } footer: {
        OnboardingBottomButton(title: "다음") {}
    }
}
