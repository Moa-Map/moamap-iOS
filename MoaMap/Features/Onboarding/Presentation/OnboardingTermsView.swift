import SwiftUI

/// 로그인 직후의 약관 동의. 필수 항목을 모두 체크해야 시작할 수 있다.
struct OnboardingTermsView: View {
    let viewModel: OnboardingViewModel
    @State private var openedTerm: OnboardingTerm?
    @Environment(\.moaColors) private var colors
    @Environment(\.moaTypography) private var typography

    private enum Metric {
        static let top: CGFloat = 18
        static let titleLeading: CGFloat = 4
        static let titleToCard: CGFloat = 20
        /// 시안의 32 에서 첫 줄이 가진 위 여백 12 를 뺀 값.
        static let cardToRows: CGFloat = 20
        static let arrowSize: CGFloat = 24
        static let arrowTrailing: CGFloat = 16
    }

    var body: some View {
        OnboardingScaffold(title: "약관 동의", onBack: viewModel.goBack) {
            EmptyView()
        } content: {
            VStack(alignment: .leading, spacing: 0) {
                Text("서비스 이용약관에\n동의해주세요")
                    .moaTextStyle(typography.title2)
                    .foregroundStyle(colors.textNormal)
                    .padding(.leading, Metric.titleLeading)
                    .padding(.bottom, Metric.titleToCard)
                Toggle(
                    isOn: Binding(
                        get: { viewModel.uiState.agreesToAllTerms },
                        set: { viewModel.setAgreesToAllTerms($0) }
                    )
                ) {
                    Text("약관 모두 동의하기")
                        .moaTextStyle(typography.subtitle1)
                        .foregroundStyle(colors.textNormal)
                }
                .toggleStyle(MoaMapCheckStyle(isCard: true))
                .padding(.bottom, Metric.cardToRows)
                ForEach(OnboardingTerm.allCases, id: \.self, content: row)
            }
            .padding(.top, Metric.top)
        } footer: {
            OnboardingBottomButton(title: "동의하고 시작하기") { viewModel.advance(from: .terms) }
                .disabled(!viewModel.uiState.canAdvance(from: .terms))
        }
        .navigationDestination(item: $openedTerm) { term in
            if let document = term.document {
                OnboardingTermDetailView(document: document) { openedTerm = nil }
            }
        }
    }

    private func row(_ term: OnboardingTerm) -> some View {
        HStack(spacing: 0) {
            Toggle(
                isOn: Binding(
                    get: { viewModel.uiState.agreedTerms.contains(term) },
                    set: { viewModel.setAgreement($0, to: term) }
                )
            ) {
                HStack(spacing: 4) {
                    Text(term.isRequired ? "(필수)" : "(선택)")
                        .moaTextStyle(typography.subtitle3)
                        .foregroundStyle(term.isRequired ? colors.textNormal : colors.textAssistive)
                    Text(term.title)
                        .moaTextStyle(typography.body2)
                        .foregroundStyle(term.isRequired ? colors.textAlternative : colors.textAssistive)
                }
            }
            .toggleStyle(MoaMapCheckStyle())
            if term.document != nil {
                Button { openedTerm = term } label: {
                    Image(.iconArrowRight)
                        .resizable()
                        .frame(width: Metric.arrowSize, height: Metric.arrowSize)
                        .foregroundStyle(colors.textNormal)
                        .contentShape(MinimumTapArea())
                }
                .buttonStyle(.plain)
                .accessibilityLabel(A11yLabel.viewTerm(title: term.title))
                .padding(.trailing, Metric.arrowTrailing)
            }
        }
    }
}

#Preview("약관 동의") { OnboardingTermsView(viewModel: OnboardingViewModel()) }
