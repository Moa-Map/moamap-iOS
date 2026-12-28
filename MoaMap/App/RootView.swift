import SwiftUI

/// 온보딩이 끝나면 4탭 화면으로 바꾼다. 온보딩을 봤는지는 아직 저장하지 않아 켤 때마다 나온다.
struct RootView: View {
    @State private var onboarding = OnboardingViewModel()

    var body: some View {
        let phase = onboarding.uiState.phase
        if phase == .steps {
            OnboardingView(viewModel: onboarding)
        } else {
            MainTabView()
                .fullScreenCover(isPresented: isInvitePresented) {
                    OnboardingInvitePopup(onClose: onboarding.dismissInvite)
                        .presentationBackground(.clear)
                }
                // 아래에서 올라오는 전환은 가운데 팝업과 맞지 않는다.
                .transaction(value: phase) { $0.disablesAnimations = true }
        }
    }

    private var isInvitePresented: Binding<Bool> {
        Binding(
            get: { onboarding.uiState.phase == .invite },
            set: { if !$0 { onboarding.dismissInvite() } }
        )
    }
}

#Preview {
    RootView()
}
