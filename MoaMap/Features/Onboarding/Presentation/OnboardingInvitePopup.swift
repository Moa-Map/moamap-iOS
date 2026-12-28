import SwiftUI

/// 지도를 만든 뒤 홈 위에 뜨는 친구 초대 팝업. 배경이 투명한 모달로 띄운다.
struct OnboardingInvitePopup: View {
    let onClose: () -> Void
    @Environment(\.moaColors) private var colors
    @Environment(\.moaTypography) private var typography

    var body: some View {
        GeometryReader { proxy in
            ZStack {
                colors.backgroundDim
                    .accessibilityHidden(true)
                // 큰 글자에서 화면을 넘치면 팝업 안에서 스크롤한다.
                ViewThatFits(in: .vertical) {
                    card
                    ScrollView { card }
                }
                .background(MoaMapPrimitiveColors.white, in: RoundedRectangle(cornerRadius: MoaMapRadius.radius16))
                .clipShape(RoundedRectangle(cornerRadius: MoaMapRadius.radius16))
                .frame(maxWidth: 320)
                .padding(20)
                // 화면 한가운데에 두되 위아래 안전 영역은 넘지 않는다.
                .padding(.vertical, max(proxy.safeAreaInsets.top, proxy.safeAreaInsets.bottom))
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .ignoresSafeArea()
        }
        .background { PresenterAccessibilityHider() }
        .accessibilityAction(.escape, onClose)
    }

    private var card: some View {
        VStack(spacing: 0) {
            VStack(spacing: 4) {
                Text(OnboardingSample.inviteTitle)
                    .moaTextStyle(typography.title3)
                    .foregroundStyle(Color.onboardingTitle)
                    .accessibilityAddTraits(.isHeader)
                Text("친구를 초대해서 같이 모아봐요")
                    .moaTextStyle(typography.body1)
                    .foregroundStyle(colors.textAssistive)
            }
            .multilineTextAlignment(.center)
            Image(decorative: "cat-invite")
                .resizable()
                .frame(width: 148, height: 148)
                // 그림의 빈 여백만큼 위아래로 겹친다.
                .padding(.vertical, -12)
            linkBox
            // 링크 공유는 다음 작업에서 연결한다.
            Button {} label: {
                Text("카톡으로 초대하기")
                    .moaTextStyle(typography.button0)
                    .foregroundStyle(colors.textWhite)
                    .frame(maxWidth: .infinity, minHeight: 48)
                    .background { Capsule().fill(MoaMapPrimitiveColors.black).moaShadow(.button) }
                    .contentShape(Capsule())
            }
            .padding(.top, 16)
            Button(action: onClose) {
                Text("나중에 할게요")
                    .moaTextStyle(typography.button0)
                    .foregroundStyle(colors.textAssistive)
                    .frame(maxWidth: .infinity, minHeight: 48)
                    .contentShape(Rectangle())
            }
        }
        .buttonStyle(.plain)
        .padding(.horizontal, 20)
        .padding(.vertical, 24)
        .frame(maxWidth: .infinity)
    }

    private var linkBox: some View {
        HStack(spacing: 9) {
            Image(decorative: "icon-link")
                .resizable()
                .frame(width: 20, height: 20)
                .foregroundStyle(colors.textAssistive)
            Text(OnboardingSample.inviteLink)
                .moaTextStyle(typography.body4)
                .foregroundStyle(colors.textAssistive)
                .frame(maxWidth: .infinity, alignment: .leading)
            // 복사는 다음 작업에서 연결한다.
            Button {} label: {
                HStack(spacing: 4) {
                    Image(.iconDuplicate)
                        .resizable()
                        // 아이콘 파일에 빈 여백이 있어 20 으로 그리고 자리는 16 만 쓴다.
                        .frame(width: 20, height: 20)
                        .frame(width: 16, height: 16)
                    Text("복사")
                        .moaTextStyle(typography.button2)
                }
                .fixedSize()
                .foregroundStyle(colors.textNormal)
                .contentShape(MinimumTapArea())
            }
            .accessibilityLabel(A11yLabel.copyInviteLink)
        }
        .padding(.leading, 16)
        .padding(.trailing, 21)
        .frame(minHeight: 50)
        .overlay {
            RoundedRectangle(cornerRadius: MoaMapRadius.radius12)
                .strokeBorder(colors.lineAlternative, lineWidth: 1)
        }
    }
}

/// 팝업이 떠 있는 동안 뒤 화면을 낭독기와 자동화 도구에서 숨긴다.
/// TabView 에는 SwiftUI 의 `accessibilityHidden` 이 듣지 않는다.
private struct PresenterAccessibilityHider: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> Controller { Controller() }
    func updateUIViewController(_ controller: Controller, context: Context) {}

    final class Controller: UIViewController {
        private weak var hiddenView: UIView?

        override func viewWillAppear(_ animated: Bool) {
            super.viewWillAppear(animated)
            hiddenView = presentingViewController?.view
            hiddenView?.accessibilityElementsHidden = true
        }

        override func viewWillDisappear(_ animated: Bool) {
            super.viewWillDisappear(animated)
            hiddenView?.accessibilityElementsHidden = false
        }
    }
}

#Preview("친구 초대 팝업") {
    OnboardingInvitePopup {}
}
