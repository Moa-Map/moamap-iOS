import SwiftUI

/// 취향 질문 1~3. 진행 막대와 제목은 같고 칩만 다르다.
struct OnboardingQuestionView: View {
    let step: OnboardingStep
    let viewModel: OnboardingViewModel
    @Environment(\.moaColors) private var colors
    @Environment(\.moaTypography) private var typography

    var body: some View {
        OnboardingScaffold(onBack: viewModel.goBack, onSkip: viewModel.skip) {
            OnboardingProgressHeader(step: step)
        } content: {
            VStack(alignment: .leading, spacing: 8) {
                Text(title)
                    .moaTextStyle(typography.title1)
                    .foregroundStyle(MoaMapPrimitiveColors.black)
                    .accessibilityAddTraits(.isHeader)
                Text(description)
                    .moaTextStyle(typography.subtitle2)
                    .foregroundStyle(colors.textAssistive)
                chips
                    .padding(.top, 16)
            }
            .padding(.top, 16)
        } footer: {
            OnboardingBottomButton(title: "다음") { viewModel.advance(from: step) }
                .disabled(!viewModel.uiState.canAdvance(from: step))
        }
    }

    private var title: String {
        switch step {
        case .preference: "어떤 장소에 가장 마음이 가나요?"
        case .companion: "주로 누구랑 같이 가나요?"
        default: "어떤 장소를 모으고 싶나요?"
        }
    }

    private var description: String {
        switch step {
        case .preference: "나의 장소 수집 취향을 골라주세요."
        case .companion: "고른 답에 맞춰 첫 지도를 미리 준비해둘게요."
        default: "마음에 드는 곳을 모두 골라주세요"
        }
    }

    @ViewBuilder
    private var chips: some View {
        let state = viewModel.uiState
        switch step {
        case .preference:
            VStack(alignment: .leading, spacing: 12) {
                ForEach(PlacePreference.allCases, id: \.self) { item in
                    OnboardingChip(title: item.title, isSelected: state.preference == item) {
                        viewModel.selectPreference(item)
                    }
                }
            }
        case .companion:
            FlowLayout(horizontalSpacing: 12, verticalSpacing: 12) {
                ForEach(Companion.allCases, id: \.self) { item in
                    OnboardingChip(title: item.title, isSelected: state.companion == item) {
                        viewModel.selectCompanion(item)
                    }
                }
            }
        default:
            FlowLayout(horizontalSpacing: 8, verticalSpacing: 12) {
                ForEach(PlaceType.allCases, id: \.self) { item in
                    OnboardingChip(title: item.title, isSelected: state.placeTypes.contains(item)) {
                        viewModel.togglePlaceType(item)
                    }
                }
            }
        }
    }
}

private struct OnboardingProgressHeader: View {
    let step: OnboardingStep

    private var index: Int { OnboardingStep.questions.firstIndex(of: step) ?? 0 }
    private var total: Int { OnboardingStep.questions.count }
    /// 시안(폭 393)에서 고양이 그림의 왼쪽 위치.
    private var catLeading: CGFloat { [61, 160, 262][index] }

    var body: some View {
        GeometryReader { proxy in
            let barWidth = proxy.size.width - 40
            ZStack(alignment: .topLeading) {
                RoundedRectangle(cornerRadius: 12)
                    .fill(MoaMapPrimitiveColors.white)
                    .overlay(alignment: .leading) {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(MoaMapPrimitiveColors.primary950)
                            .frame(width: barWidth * CGFloat(index + 1) / CGFloat(total))
                    }
                    .frame(width: barWidth, height: 10)
                    .offset(x: 20, y: 34)
                Image(decorative: "cat-question")
                    .resizable()
                    .frame(width: 162, height: 90)
                    .offset(x: proxy.size.width * catLeading / 393, y: -21)
            }
        }
        .frame(height: 69)
        .allowsHitTesting(false)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(A11yLabel.onboardingStep(current: index + 1, total: total))
    }
}

#Preview("질문 1") { OnboardingQuestionView(step: .placeTypes, viewModel: OnboardingViewModel()) }
#Preview("질문 2") { OnboardingQuestionView(step: .preference, viewModel: OnboardingViewModel()) }
#Preview("질문 3") { OnboardingQuestionView(step: .companion, viewModel: OnboardingViewModel()) }
