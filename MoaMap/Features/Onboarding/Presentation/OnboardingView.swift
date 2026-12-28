import SwiftUI

struct OnboardingView: View {
    let viewModel: OnboardingViewModel

    var body: some View {
        NavigationStack(
            path: Binding(get: { viewModel.uiState.path }, set: { viewModel.systemDidChangePath($0) })
        ) {
            OnboardingIntroView { viewModel.advance(from: .intro) }
                .navigationDestination(for: OnboardingStep.self, destination: destination)
        }
    }

    @ViewBuilder
    private func destination(_ step: OnboardingStep) -> some View {
        switch step {
        case .intro: EmptyView()
        case .terms: OnboardingTermsView(viewModel: viewModel)
        case .placeTypes, .preference, .companion: OnboardingQuestionView(step: step, viewModel: viewModel)
        case .result: OnboardingResultView(viewModel: viewModel)
        case .createMap: OnboardingCreateMapView(viewModel: viewModel)
        }
    }
}

#Preview("온보딩") {
    OnboardingView(viewModel: OnboardingViewModel())
}
