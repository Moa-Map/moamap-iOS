import SwiftUI

struct OnboardingIntroView: View {
    let onLogin: () -> Void

    var body: some View {
        GeometryReader { proxy in
            // 시안(852)에서 그림과 버튼을 뺀 여백을 위 · 가운데 · 아래 149:100:109 로 나눈다.
            let freeSpace = max(0, proxy.size.height - 283 - 118)
            VStack(spacing: 0) {
                ScrollView {
                    VStack(spacing: 14) {
                        Image(.catIntro)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 300, height: 213)
                        Image(.logoText)
                            .resizable()
                            .frame(width: 200, height: 56)
                    }
                    .accessibilityHidden(true)
                    .frame(maxWidth: .infinity)
                    .padding(.top, freeSpace * 149 / 358)
                }
                .scrollBounceBehavior(.basedOnSize)

                VStack(spacing: 12) {
                    SocialLoginButton(
                        title: "Google 로그인", logo: .logoGoogle,
                        textColor: Color(argb: 0xD91F_1F1F), background: MoaMapPrimitiveColors.white,
                        border: Color(argb: 0xFF74_7775), label: A11yLabel.loginGoogle, action: onLogin
                    )
                    SocialLoginButton(
                        title: "카카오 로그인", logo: .logoKakao,
                        textColor: Color(argb: 0xD900_0000), background: Color(argb: 0xFFFE_E500),
                        border: .clear, label: A11yLabel.loginKakao, action: onLogin
                    )
                }
                .padding(.horizontal, 20)
                .padding(.bottom, max(14, freeSpace * 109 / 358))
            }
        }
        .background { MoaMapPaperBackground() }
        .toolbar(.hidden, for: .navigationBar)
    }
}

/// 색은 각 로그인 사업자의 지정 값이라 토큰을 쓰지 않는다.
private struct SocialLoginButton: View {
    let title: String
    let logo: ImageResource
    let textColor: Color
    let background: Color
    let border: Color
    let label: String
    let action: () -> Void
    @Environment(\.moaTypography) private var typography

    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                Image(logo)
                    .resizable()
                    .frame(width: 24, height: 24)
                Text(title)
                    .moaTextStyle(typography.button0)
                    .foregroundStyle(textColor)
            }
            .frame(maxWidth: .infinity, minHeight: 53)
            .background(background, in: Capsule())
            .overlay { Capsule().strokeBorder(border, lineWidth: 1) }
            .contentShape(Capsule())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(label)
    }
}

#Preview("첫 화면") {
    OnboardingIntroView {}
}
