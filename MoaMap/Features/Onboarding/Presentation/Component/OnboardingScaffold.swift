import SwiftUI

extension Color {
    /// 시안의 제목 색. 토큰에 없다.
    static let onboardingTitle = Color(argb: 0xFF1A_1C1E)
}

/// 첫 화면을 뺀 온보딩 화면의 틀. 상단 바와 `header` · `footer` 는 고정이고 `content` 만 스크롤된다.
struct OnboardingScaffold<Header: View, Content: View, Footer: View>: View {
    let onBack: () -> Void
    let onSkip: () -> Void
    @ViewBuilder let header: Header
    @ViewBuilder let content: Content
    @ViewBuilder let footer: Footer

    var body: some View {
        VStack(spacing: 0) {
            OnboardingTopBar(onBack: onBack, onSkip: onSkip)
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
    let onBack: () -> Void
    let onSkip: () -> Void
    @Environment(\.moaColors) private var colors
    @Environment(\.moaTypography) private var typography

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
            Button(action: onSkip) {
                Text("건너뛰기")
                    .moaTextStyle(typography.button3)
                    .foregroundStyle(colors.textAssistive)
                    .contentShape(MinimumTapArea())
            }
        }
        .buttonStyle(.plain)
        .padding(.leading, 18)
        .padding(.trailing, 20)
        .frame(minHeight: 52)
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
