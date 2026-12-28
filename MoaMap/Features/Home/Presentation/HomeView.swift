import SwiftUI

struct HomeView: View {
    @Environment(\.moaColors) private var colors
    @Environment(\.moaTypography) private var typography

    private enum Metric {
        static let top: CGFloat = 6
        static let searchHeight: CGFloat = 48
        static let searchLeading: CGFloat = 12
        static let searchTrailing: CGFloat = 8
        static let icon: CGFloat = 24
        static let catWidth: CGFloat = 220
        static let catHeight: CGFloat = 147
        static let catOverlap: CGFloat = -38
        static let chipHorizontal: CGFloat = 16
        static let chipVertical: CGFloat = 8
    }

    var body: some View {
        MoaMapTabScreen {
            MoaMapLogoBar(icon: .iconAlarm, label: A11yLabel.notifications) {}
        } content: {
            VStack(alignment: .leading, spacing: 32) {
                hero
                favoriteMap
                collection
            }
            .padding(.top, Metric.top)
        }
    }

    private var hero: some View {
        VStack(spacing: -4) {
            Text("가고 싶은 곳을\n지도에 담아보세요")
                .moaTextStyle(typography.display2)
                .foregroundStyle(colors.textNormal)
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity)
                .accessibilityAddTraits(.isHeader)
            // 고양이 앞발이 입력칸 위쪽 끝에 걸친다.
            VStack(spacing: Metric.catOverlap) {
                Image(.catHome)
                    .resizable()
                    .frame(width: Metric.catWidth, height: Metric.catHeight)
                    .allowsHitTesting(false)
                    .accessibilityHidden(true)
                    .zIndex(1)
                linkField
            }
        }
    }

    private var linkField: some View {
        HStack(spacing: 4) {
            Image(.iconLink)
                .resizable()
                .frame(width: Metric.icon, height: Metric.icon)
                .foregroundStyle(colors.textNormal)
                .accessibilityHidden(true)
            Text("복사한 링크 붙여넣기")
                .moaTextStyle(typography.body4)
                .foregroundStyle(colors.textAssistive)
                .frame(maxWidth: .infinity, alignment: .leading)
            MoaMapButton(title: "담기", size: .small) {}
        }
        .padding(.leading, Metric.searchLeading)
        .padding(.trailing, Metric.searchTrailing)
        .frame(minHeight: Metric.searchHeight)
        .moaSurface(in: Capsule(style: .circular), hasShadow: true)
    }

    private var favoriteMap: some View {
        VStack(spacing: 12) {
            HStack {
                Text("가장 좋아하는 지도")
                    .moaTextStyle(typography.title2)
                    .foregroundStyle(colors.textNormal)
                    .accessibilityAddTraits(.isHeader)
                Spacer()
                Button {} label: {
                    Text("전체 보기")
                        .moaTextStyle(typography.body1)
                        .foregroundStyle(colors.textAssistive)
                        .contentShape(MinimumTapArea())
                }
                .buttonStyle(.plain)
            }
            FavoriteMapCard()
        }
    }

    private var collection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(HomeSample.collectionTitle)
                .moaTextStyle(typography.title2)
                .foregroundStyle(colors.textNormal)
                .accessibilityAddTraits(.isHeader)
            ScrollView(.horizontal) {
                HStack(spacing: 4) {
                    ForEach(HomeSample.themes, id: \.self, content: themeChip)
                }
            }
            .scrollIndicators(.hidden)
            .scrollClipDisabled()
            CollectionBanner()
        }
    }

    private func themeChip(_ title: String) -> some View {
        let isSelected = title == HomeSample.themes.first
        return Button {} label: {
            Text(title)
                .moaTextStyle(typography.button1)
                .foregroundStyle(colors.textWhite)
                .padding(.horizontal, Metric.chipHorizontal)
                .padding(.vertical, Metric.chipVertical)
                .background(isSelected ? MoaMapPrimitiveColors.primary950 : MoaMapPrimitiveColors.primary150, in: Capsule(style: .circular))
                .contentShape(MinimumTapArea())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

/// 접힌 종이 지도 위에 사진이 놓인 카드.
private struct FavoriteMapCard: View {
    @Environment(\.moaColors) private var colors
    @Environment(\.moaTypography) private var typography

    /// 시안(353×235)의 좌표. 사진은 흰 테두리까지 그려진 그림이라 테두리 2 만큼 크다.
    private static let pieces: [(image: ImageResource, frame: CGRect)] = [
        (.homeMap1, CGRect(x: 0, y: 0, width: 113, height: 235)),
        (.homeMap2, CGRect(x: 113, y: 0, width: 119, height: 235)),
        (.homeMap3, CGRect(x: 232, y: 9, width: 121, height: 226)),
        (.homePhoto1, CGRect(x: 7, y: 67.8, width: 101.3, height: 101.3)),
        (.homePhoto2, CGRect(x: 85.5, y: 32, width: 84, height: 84)),
        (.homePhoto3, CGRect(x: 170.6, y: 74, width: 90.6, height: 90.6)),
        (.homePhoto4, CGRect(x: 248.3, y: 41, width: 94.1, height: 94.1)),
        (.pawOutline, CGRect(x: 153, y: 45, width: 20, height: 21)),
        (.pawOutline, CGRect(x: 35, y: 71, width: 20, height: 21)),
        (.pawOutline, CGRect(x: 194, y: 66, width: 20, height: 21)),
        (.pawOutline, CGRect(x: 295.5, y: 35, width: 20, height: 21)),
    ]

    private enum Metric {
        static let width: CGFloat = 353
        static let height: CGFloat = 235
        static let infoHeight: CGFloat = 100
        static let infoHorizontal: CGFloat = 15
        static let infoVertical: CGFloat = 11
        static let infoRadius: CGFloat = 8
        static let buttonHorizontal: CGFloat = 12
        static let buttonVertical: CGFloat = 8
        static let badgeWidth: CGFloat = 48
        static let badgeHeight: CGFloat = 36
        static let badgeLift: CGFloat = -28
    }

    var body: some View {
        ScaledCanvas(width: Metric.width, height: Metric.height) {
            ForEach(Array(Self.pieces.enumerated()), id: \.offset) { _, piece in
                Image(piece.image)
                    .resizable()
                    .frame(width: piece.frame.width, height: piece.frame.height)
                    .offset(x: piece.frame.minX, y: piece.frame.minY)
            }
        }
        .accessibilityHidden(true)
        .overlay(alignment: .bottom) { info }
    }

    private var info: some View {
        VStack(spacing: 0) {
            VStack(alignment: .leading, spacing: 2) {
                Text(HomeSample.mapName).moaTextStyle(typography.subtitle2)
                Text(HomeSample.mapSummary).moaTextStyle(typography.body4)
            }
            .foregroundStyle(colors.textWhite)
            .frame(maxWidth: .infinity, alignment: .leading)
            .accessibilityElement(children: .combine)
            openButton
                .frame(maxWidth: .infinity, alignment: .trailing)
        }
        .padding(.horizontal, Metric.infoHorizontal)
        .padding(.vertical, Metric.infoVertical)
        .frame(minHeight: Metric.infoHeight)
        .background(MoaMapPrimitiveColors.primary700.opacity(0.6))
        .background(.ultraThinMaterial)
        .clipShape(UnevenRoundedRectangle(bottomLeadingRadius: Metric.infoRadius, bottomTrailingRadius: Metric.infoRadius))
    }

    private var openButton: some View {
        Button {} label: {
            Text("지도 열기")
                .moaTextStyle(typography.button2)
                .foregroundStyle(colors.textNormal)
                .padding(.horizontal, Metric.buttonHorizontal)
                .padding(.vertical, Metric.buttonVertical)
                .moaSurface(in: Capsule(style: .circular))
                .contentShape(MinimumTapArea())
        }
        .buttonStyle(.plain)
        .overlay(alignment: .topTrailing) {
            Image(.homeBadge)
                .resizable()
                .frame(width: Metric.badgeWidth, height: Metric.badgeHeight)
                .offset(y: Metric.badgeLift)
                .allowsHitTesting(false)
                .accessibilityHidden(true)
        }
    }
}

private struct CollectionBanner: View {
    @Environment(\.moaColors) private var colors
    @Environment(\.moaTypography) private var typography

    private enum Metric {
        static let height: CGFloat = 340
        static let inset: CGFloat = 20
        static let badgeHorizontal: CGFloat = 12
        static let badgeVertical: CGFloat = 4
        static let button: CGFloat = 40
        static let icon: CGFloat = 24
    }

    var body: some View {
        VStack(alignment: .trailing, spacing: 0) {
            Text("New!")
                .moaTextStyle(typography.body1)
                .foregroundStyle(colors.textWhite)
                .padding(.horizontal, Metric.badgeHorizontal)
                .padding(.vertical, Metric.badgeVertical)
                .background(colors.statusError, in: Capsule(style: .circular))
            Spacer(minLength: Metric.inset)
            HStack {
                VStack(alignment: .leading, spacing: 0) {
                    Text(HomeSample.bannerTitle).moaTextStyle(typography.title3)
                    Text(HomeSample.bannerDescription).moaTextStyle(typography.body3)
                }
                .foregroundStyle(colors.textWhite)
                .frame(maxWidth: .infinity, alignment: .leading)
                .accessibilityElement(children: .combine)
                Button {} label: {
                    Image(.iconBannerArrow)
                        .resizable()
                        .frame(width: Metric.icon, height: Metric.icon)
                        .foregroundStyle(colors.textNormal)
                        .frame(width: Metric.button, height: Metric.button)
                        .moaSurface(in: Circle())
                        .contentShape(MinimumTapArea())
                }
                .buttonStyle(.plain)
                .accessibilityLabel(A11yLabel.viewCollection(title: HomeSample.collectionTitle))
            }
        }
        .padding(Metric.inset)
        .frame(minHeight: Metric.height)
        .background {
            Image(decorative: "photo-cafe")
                .resizable()
                .scaledToFill()
                .overlay {
                    LinearGradient(
                        stops: [.init(color: .clear, location: 0.33), .init(color: .black.opacity(0.7), location: 1)],
                        startPoint: .top, endPoint: .bottom
                    )
                }
        }
        .clipShape(RoundedRectangle(cornerRadius: MoaMapRadius.radius16))
    }
}

#Preview("홈") { HomeView() }
