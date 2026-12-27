import SwiftUI

struct OnboardingResultView: View {
    let viewModel: OnboardingViewModel
    @Environment(\.moaColors) private var colors
    @Environment(\.moaTypography) private var typography

    var body: some View {
        OnboardingScaffold(onBack: viewModel.goBack, onSkip: viewModel.skip) {
            Image(decorative: "cat-result")
                .resizable()
                .frame(width: 216, height: 144)
                // 시안에서 그림이 상단 바와 40 겹친다.
                .padding(.top, -40)
                .allowsHitTesting(false)
        } content: {
            VStack(spacing: 0) {
                Text(OnboardingSample.resultBadge)
                    .moaTextStyle(typography.button0)
                    .foregroundStyle(colors.textNormal)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 8)
                    .background(MoaMapPrimitiveColors.white, in: Capsule())
                Text(OnboardingSample.resultTitle)
                    .moaTextStyle(typography.display2)
                    .foregroundStyle(colors.textNormal)
                    .multilineTextAlignment(.center)
                    .accessibilityAddTraits(.isHeader)
                    .padding(.top, 12)
                planCard
                    .padding(.top, 47)
            }
            .frame(maxWidth: .infinity)
            .padding(.top, 14)
        } footer: {
            OnboardingBottomButton(title: "첫 지도 만들기") { viewModel.advance(from: .result) }
        }
    }

    private var planCard: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("이렇게 준비해뒀어요")
                .moaTextStyle(typography.title3)
                .foregroundStyle(Color.onboardingTitle)
            Text(OnboardingSample.resultDescription)
                .moaTextStyle(typography.body3)
                .foregroundStyle(colors.textAssistive)
            VStack(alignment: .leading, spacing: 0) {
                planRow(icon: "tab-map", title: "첫 지도 이름", value: OnboardingSample.firstMapName)
                planRow(icon: "icon-friends", title: "함께할 사람", value: OnboardingSample.companionPlan)
                planRow(icon: "icon-ping", title: "처음 담을 장소", value: OnboardingSample.firstPlaces)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
        .background {
            RoundedRectangle(cornerRadius: MoaMapRadius.radius16)
                .fill(MoaMapPrimitiveColors.white)
                .moaShadow(.default)
        }
    }

    private func planRow(icon: String, title: String, value: String) -> some View {
        HStack(spacing: 12) {
            Image(decorative: icon)
                .resizable()
                .frame(width: 16, height: 16)
                .foregroundStyle(colors.textWhite)
                .frame(width: 32, height: 32)
                .background(MoaMapPrimitiveColors.primary950, in: Circle())
            VStack(alignment: .leading, spacing: 0) {
                // 시안이 토큰에 없는 색을 쓴다.
                Text(title)
                    .moaTextStyle(typography.body3)
                    .foregroundStyle(Color(argb: 0xFF8D_949A))
                Text(value)
                    .moaTextStyle(typography.subtitle3)
                    .foregroundStyle(Color.onboardingTitle)
            }
        }
        .padding(.vertical, 8)
        .accessibilityElement(children: .combine)
    }
}

#Preview("취향 결과") { OnboardingResultView(viewModel: OnboardingViewModel()) }
