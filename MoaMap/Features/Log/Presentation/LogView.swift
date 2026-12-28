import SwiftUI

struct LogView: View {
    @Environment(\.moaColors) private var colors
    @Environment(\.moaTypography) private var typography

    private enum Metric {
        static let statsHeight: CGFloat = 117
        static let statsLeading: CGFloat = 16
        static let statsTop: CGFloat = 29
        static let statHorizontal: CGFloat = 2
        static let lineWidth: CGFloat = 1
        static let catWidth: CGFloat = 139
        static let catHeight: CGFloat = 104
        static let catOffset = CGSize(width: 7, height: -6)
        /// 고양이 그림 왼쪽의 빈 여백. 글자와 겹쳐도 보이지 않는다.
        static let catInset: CGFloat = -20
        static let toggleBottom: CGFloat = 30
        static let toggleWidth: CGFloat = 44
        static let toggleHeight: CGFloat = 40
        static let toggleIcon: CGFloat = 26
        static let toggleRadius: CGFloat = 8
    }

    var body: some View {
        MoaMapTabScreen {
            MoaMapTitleBar(title: MainTab.log.screenTitle)
        } content: {
            VStack(spacing: 0) {
                // 화면이 좁거나 글자가 커서 고양이가 숫자를 가리게 되면 고양이를 뺀다.
                ViewThatFits(in: .horizontal) {
                    HStack(alignment: .top, spacing: 0) {
                        stats
                        Spacer(minLength: 0)
                        Image(.catLog)
                            .resizable()
                            .frame(width: Metric.catWidth, height: Metric.catHeight)
                            .offset(Metric.catOffset)
                            .padding(.leading, Metric.catInset)
                            .accessibilityHidden(true)
                    }
                    stats
                }
                .frame(maxWidth: .infinity, minHeight: Metric.statsHeight, alignment: .topLeading)
                viewToggle
                    .padding(.bottom, Metric.toggleBottom)
                    .frame(maxWidth: .infinity, alignment: .trailing)
                VStack(spacing: 11) {
                    ForEach(LogSample.albums) { LogAlbumCard(album: $0) }
                }
            }
        }
    }

    private var stats: some View {
        HStack(spacing: 32) {
            stat("사진", value: "\(LogSample.photoCount)장")
            Rectangle().fill(colors.lineAlternative).frame(width: Metric.lineWidth)
            stat("이번 달 방문", value: "\(LogSample.monthlyVisits)곳")
        }
        .fixedSize(horizontal: false, vertical: true)
        .padding(.leading, Metric.statsLeading)
        .padding(.top, Metric.statsTop)
    }

    private func stat(_ title: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title).moaTextStyle(typography.subtitle3)
            Text(value).moaTextStyle(typography.title1)
        }
        .foregroundStyle(colors.textNormal)
        .padding(.horizontal, Metric.statHorizontal)
        .accessibilityElement(children: .combine)
    }

    private var viewToggle: some View {
        HStack(spacing: 0) {
            toggleButton(.iconLogList, label: A11yLabel.listView, isSelected: true)
            toggleButton(.iconCalendar, label: A11yLabel.calendarView, isSelected: false)
        }
        .moaSurface(in: RoundedRectangle(cornerRadius: Metric.toggleRadius))
        .clipShape(RoundedRectangle(cornerRadius: Metric.toggleRadius))
    }

    private func toggleButton(_ icon: ImageResource, label: String, isSelected: Bool) -> some View {
        Button {} label: {
            Image(icon)
                .resizable()
                .frame(width: Metric.toggleIcon, height: Metric.toggleIcon)
                .foregroundStyle(isSelected ? colors.textWhite : colors.textDisable)
                .frame(width: Metric.toggleWidth, height: Metric.toggleHeight)
                .background { if isSelected { Rectangle().fill(colors.textNormal) } }
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(label)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

/// 비스듬히 겹친 사진 네 장의 아래쪽을 반투명 카드가 덮는다.
private struct LogAlbumCard: View {
    let album: LogAlbum
    @Environment(\.moaColors) private var colors
    @Environment(\.moaTypography) private var typography

    /// 시안(353×159)에서 사진의 가운데 위치와 기울기.
    private static let slots: [(center: CGPoint, degrees: Double)] = [
        (CGPoint(x: 62.5, y: 53.3), -6), (CGPoint(x: 138.5, y: 53.3), -2),
        (CGPoint(x: 214.5, y: 53.3), 2), (CGPoint(x: 290.5, y: 53.3), 6),
    ]

    private enum Metric {
        static let width: CGFloat = 353
        static let height: CGFloat = 159
        static let photoWidth: CGFloat = 88
        static let photoHeight: CGFloat = 98
        static let cardTop: CGFloat = 67
        static let cardHeight: CGFloat = 92
        static let cardRadius: CGFloat = 20
        static let paw: CGFloat = 33
        static let pawTop: CGFloat = 6
        static let pawTrailing: CGFloat = 35
    }

    var body: some View {
        VStack(spacing: 8) {
            ScaledCanvas(width: Metric.width, height: Metric.height) {
                ForEach(Array(zip(album.photos, Self.slots).enumerated()), id: \.offset) { _, item in
                    photo(item.0)
                        .rotationEffect(.degrees(item.1.degrees))
                        .position(item.1.center)
                }
                glass.offset(y: Metric.cardTop)
            }
            .accessibilityHidden(true)
            VStack(spacing: 0) {
                Text(album.name)
                    .moaTextStyle(typography.title3)
                    .foregroundStyle(colors.textNormal)
                Text("사진 \(album.photoCount)장")
                    .moaTextStyle(typography.subtitle3)
                    .foregroundStyle(colors.textAssistive)
            }
            .accessibilityElement(children: .combine)
        }
    }

    private func photo(_ image: ImageResource) -> some View {
        Image(image)
            .resizable()
            .scaledToFill()
            .frame(width: Metric.photoWidth, height: Metric.photoHeight)
            .clipShape(RoundedRectangle(cornerRadius: MoaMapRadius.radius12))
            .moaShadow(.button)
    }

    private var glass: some View {
        RoundedRectangle(cornerRadius: Metric.cardRadius)
            .fill(album.tint)
            .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: Metric.cardRadius))
            .frame(width: Metric.width, height: Metric.cardHeight)
            .overlay(alignment: .topTrailing) {
                Image(.pawOutline)
                    .resizable()
                    .frame(width: Metric.paw, height: Metric.paw)
                    .padding(.top, Metric.pawTop)
                    .padding(.trailing, Metric.pawTrailing)
            }
    }
}

#Preview("로그") { LogView() }
