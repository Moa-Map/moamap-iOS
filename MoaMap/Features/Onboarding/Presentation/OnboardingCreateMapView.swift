import SwiftUI

struct OnboardingCreateMapView: View {
    let viewModel: OnboardingViewModel
    @FocusState private var isNameFocused: Bool
    @Environment(\.moaColors) private var colors
    @Environment(\.moaTypography) private var typography

    var body: some View {
        OnboardingScaffold(onBack: viewModel.goBack, onSkip: viewModel.skip) {
            EmptyView()
        } content: {
            VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("첫 지도를 만들어요")
                        .moaTextStyle(typography.title1)
                        .foregroundStyle(Color.onboardingTitle)
                        .accessibilityAddTraits(.isHeader)
                    Text("이름이랑 처음 담을 장소를 준비해뒀어요.")
                        .moaTextStyle(typography.subtitle2)
                        .foregroundStyle(colors.textAssistive)
                }
                .padding(.bottom, 7)
                nameSection
                placesSection
                companionSection
            }
            .padding(.top, 12)
        } footer: {
            footer
        }
        .scrollDismissesKeyboard(.immediately)
        .onTapGesture { isNameFocused = false }
    }

    private var nameSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionTitle("지도 이름")
            OnboardingNameField(
                text: Binding(get: { viewModel.uiState.mapName }, set: { viewModel.setMapName($0) }),
                isFocused: $isNameFocused
            )
        }
    }

    private var placesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            VStack(alignment: .leading, spacing: 2) {
                sectionTitle("이런 곳부터 담아볼까요?")
                Text(OnboardingSample.recommendationReason)
                    .moaTextStyle(typography.body1)
                    .foregroundStyle(colors.textAssistive)
            }
            VStack(spacing: 8) {
                ForEach(OnboardingSample.places) { place in
                    RecommendedPlaceCard(place: place, isAdded: viewModel.uiState.addedPlaceIDs.contains(place.id)) {
                        viewModel.togglePlace(id: place.id)
                    }
                }
            }
        }
    }

    private var companionSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionTitle("함께할 사람")
            HStack(spacing: 12) {
                Image(.iconPeopleFill)
                    .resizable()
                    .frame(width: 32, height: 32)
                    .foregroundStyle(colors.textNormal)
                    .accessibilityHidden(true)
                VStack(alignment: .leading, spacing: 8) {
                    Text("친구랑 같이 쓸까요?")
                        .moaTextStyle(typography.subtitle3)
                        .foregroundStyle(colors.textNormal)
                    Text("만들면 바로 초대 링크가 나와요")
                        .moaTextStyle(typography.caption1)
                        .foregroundStyle(colors.textAssistive)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .accessibilityElement(children: .combine)
                Toggle(
                    A11yLabel.inviteToggle,
                    isOn: Binding(get: { viewModel.uiState.invitesFriend }, set: { viewModel.setInvitesFriend($0) })
                )
                .toggleStyle(OnboardingSwitchStyle())
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 16)
        }
    }

    private var footer: some View {
        OnboardingBottomButton(title: "지도 만들기") { viewModel.advance(from: .createMap) }
            .disabled(!viewModel.uiState.canAdvance(from: .createMap))
            .padding(.top, 19)
            .background {
                colors.backgroundSecondary
                    .overlay(alignment: .top) { colors.lineNormal.frame(height: 1) }
                    .ignoresSafeArea(edges: .bottom)
            }
    }

    private func sectionTitle(_ title: String) -> some View {
        Text(title)
            .moaTextStyle(typography.title3)
            .foregroundStyle(Color.onboardingTitle)
            .accessibilityAddTraits(.isHeader)
    }
}

private struct RecommendedPlaceCard: View {
    let place: RecommendedPlace
    let isAdded: Bool
    let onToggle: () -> Void
    @Environment(\.moaColors) private var colors
    @Environment(\.moaTypography) private var typography

    var body: some View {
        HStack(spacing: 12) {
            Image(.paw)
                .resizable()
                .frame(width: 51, height: 51)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 8) {
                Text(place.name)
                    .moaTextStyle(typography.subtitle3)
                    .foregroundStyle(colors.textNormal)
                HStack(spacing: 4) {
                    ForEach(place.tags, id: \.self) { tag in
                        Text(tag)
                            .moaTextStyle(typography.caption1)
                            .foregroundStyle(colors.textAssistive)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 4)
                            .background(MoaMapPrimitiveColors.primary50, in: Capsule())
                    }
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .accessibilityElement(children: .combine)
            addButton
        }
        .padding(16)
        .background {
            RoundedRectangle(cornerRadius: MoaMapRadius.radius12)
                .fill(MoaMapPrimitiveColors.white)
                .shadow(color: .black.opacity(0.04), radius: 4)
        }
    }

    private var addButton: some View {
        Button(action: onToggle) {
            HStack(spacing: 2) {
                Image(isAdded ? .iconCheck : .iconAdd)
                    .resizable()
                    .frame(width: 20, height: 20)
                Text(isAdded ? "담음" : "담기")
                    .moaTextStyle(typography.button2)
            }
            .fixedSize()
            .foregroundStyle(colors.textWhite)
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(
                isAdded ? MoaMapPrimitiveColors.primary250 : MoaMapPrimitiveColors.primary950,
                in: RoundedRectangle(cornerRadius: 20)
            )
            .contentShape(MinimumTapArea())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(
            isAdded ? A11yLabel.removePlace(placeName: place.name) : A11yLabel.addPlace(placeName: place.name)
        )
    }
}

#Preview("첫 지도 만들기") { OnboardingCreateMapView(viewModel: OnboardingViewModel()) }
