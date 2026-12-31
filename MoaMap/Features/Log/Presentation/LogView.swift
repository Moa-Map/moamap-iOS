import SwiftUI

struct LogView: View {
    @Environment(\.moaColors) private var colors
    @Environment(\.moaTypography) private var typography

    @State private var pocketStyle = AlbumPocketStyle.translucent

    private enum Metric {
        static let statsHeight: CGFloat = 125
        static let statsLeading: CGFloat = 16
        static let statsTop: CGFloat = 37
        static let statHorizontal: CGFloat = 2
        static let lineWidth: CGFloat = 1
        static let catWidth: CGFloat = 111
        static let catHeight: CGFloat = 111
        static let catTop: CGFloat = -3
        static let toggleBottom: CGFloat = 26
        static let toggleWidth: CGFloat = 50
        static let toggleHeight: CGFloat = 45
        static let toggleIcon: CGFloat = 30
        static let toggleRadius: CGFloat = 8
        static let gridHorizontal: CGFloat = 12
        static let switcherTrailing: CGFloat = 20
    }

    var body: some View {
        MoaMapTabScreen {
            MoaMapTitleBar(title: MainTab.log.screenTitle)
                .overlay(alignment: .trailing) {
                    LogDesignSwitcher(selection: $pocketStyle)
                        .padding(.trailing, Metric.switcherTrailing)
                }
        } content: {
            VStack(spacing: 0) {
                // 화면이 좁거나 글자가 커서 고양이가 숫자를 가리게 되면 고양이를 뺀다.
                ViewThatFits(in: .horizontal) {
                    HStack(alignment: .top, spacing: 0) {
                        stats
                        Spacer(minLength: 0)
                        Image(.catAlbum)
                            .resizable()
                            .frame(width: Metric.catWidth, height: Metric.catHeight)
                            .offset(y: Metric.catTop)
                            .accessibilityHidden(true)
                    }
                    stats
                }
                .frame(maxWidth: .infinity, minHeight: Metric.statsHeight, alignment: .topLeading)
                viewToggle
                    .padding(.bottom, Metric.toggleBottom)
                    .frame(maxWidth: .infinity, alignment: .trailing)
                VStack(spacing: 40) {
                    ForEach(LogSample.rows) { row in
                        HStack(alignment: .top, spacing: 26.5) {
                            ForEach(row.albums) { LogAlbumCell(album: $0, style: pocketStyle, overhang: row.overhang) }
                        }
                    }
                }
                .padding(.horizontal, Metric.gridHorizontal)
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

private struct LogAlbumCell: View {
    let album: LogAlbum
    let style: AlbumPocketStyle
    let overhang: CGFloat
    @Environment(\.moaColors) private var colors
    @Environment(\.moaTypography) private var typography

    private enum Metric {
        static let icon: CGFloat = 20
    }

    var body: some View {
        VStack(spacing: 12) {
            MoaMapAlbumCover(photos: album.photos, tint: album.tint, style: style, overhang: overhang)
            HStack(alignment: .top, spacing: 2) {
                VStack(spacing: 0) {
                    Text(album.name)
                        .moaTextStyle(typography.subtitle1)
                        .foregroundStyle(colors.textNormal)
                        .lineLimit(1)
                        .minimumScaleFactor(0.7)
                    Text("사진 \(album.photoCount)장")
                        .moaTextStyle(typography.body2)
                        .foregroundStyle(colors.textAssistive)
                }
                Image(.iconMenuHorizontal)
                    .resizable()
                    .frame(width: Metric.icon, height: Metric.icon)
                    .foregroundStyle(colors.textNormal)
                    .accessibilityHidden(true)
            }
            .accessibilityElement(children: .combine)
        }
        .frame(maxWidth: .infinity)
    }
}

/// 디자이너가 시안 네 개를 바꿔 보는 버튼. 시안에는 없는 확인용이다.
private struct LogDesignSwitcher: View {
    @Binding var selection: AlbumPocketStyle
    @Environment(\.moaColors) private var colors
    @Environment(\.moaTypography) private var typography

    private enum Metric {
        static let width: CGFloat = 44
        static let height: CGFloat = 32
    }

    var body: some View {
        VStack(alignment: .trailing, spacing: 2) {
            HStack(spacing: 0) {
                ForEach(AlbumPocketStyle.allCases) { style in
                    let isSelected = style == selection
                    Button { selection = style } label: {
                        Text("\(style.rawValue)")
                            .moaTextStyle(typography.subtitle3)
                            .foregroundStyle(isSelected ? colors.textWhite : colors.textNormal)
                            .frame(width: Metric.width, height: Metric.height)
                            .background { if isSelected { Capsule(style: .circular).fill(colors.textNormal) } }
                            .contentShape(MinimumTapArea())
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("시안 \(style.rawValue), \(style.name)")
                    .accessibilityAddTraits(isSelected ? .isSelected : [])
                }
            }
            .moaSurface(in: Capsule(style: .circular), hasShadow: true)
            Text(selection.name)
                .moaTextStyle(typography.caption0)
                .foregroundStyle(colors.textAssistive)
                .accessibilityHidden(true)
        }
        // 확인용 버튼이라 글자를 키워도 제목 줄 높이를 넘지 않게 둔다.
        .dynamicTypeSize(.large)
    }
}

#Preview("로그") { LogView() }
