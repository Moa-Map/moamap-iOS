import SwiftUI

struct MyMapView: View {
    @Environment(\.moaColors) private var colors
    @Environment(\.moaTypography) private var typography

    private enum Metric {
        static let summaryTop: CGFloat = 32
        static let summaryLeading: CGFloat = 90
        static let summaryPadding: CGFloat = 20
        static let summaryBottom: CGFloat = 16
        static let catWidth: CGFloat = 146
        static let catHeight: CGFloat = 109
        static let catOffset = CGSize(width: -29, height: -10)
    }

    var body: some View {
        MoaMapTabScreen {
            MoaMapTitleBar(title: MainTab.map.screenTitle)
        } content: {
            VStack(spacing: 0) {
                summary
                VStack(spacing: 12) {
                    ForEach(Array(MyMapSample.maps.enumerated()), id: \.offset) { index, name in
                        if index > 0 {
                            Rectangle().fill(colors.lineNormal).frame(height: MyMapRow.lineHeight)
                        }
                        MyMapRow(name: name)
                    }
                }
            }
        }
    }

    private var summary: some View {
        Text("\(MyMapSample.friendCount)명과 함께 지도 \(MyMapSample.maps.count)개를 모았어요")
            .moaTextStyle(typography.subtitle2)
            .foregroundStyle(colors.textNormal)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.leading, Metric.summaryLeading)
            .padding(.trailing, Metric.summaryPadding)
            .padding(.vertical, Metric.summaryPadding)
            .moaSurface(hasShadow: true)
            .padding(.top, Metric.summaryTop - 10)
            .overlay(alignment: .topLeading) {
                Image(.catMap)
                    .resizable()
                    .frame(width: Metric.catWidth, height: Metric.catHeight)
                    .offset(Metric.catOffset)
                    .accessibilityHidden(true)
            }
            .padding(.bottom, Metric.summaryBottom + 10)
    }
}

private struct MyMapRow: View {
    static let lineHeight: CGFloat = 1
    let name: String
    @Environment(\.moaColors) private var colors
    @Environment(\.moaTypography) private var typography

    private enum Metric {
        static let thumbnail: CGFloat = 64
        static let avatar: CGFloat = 34
        static let avatarOverlap: CGFloat = -9
        static let horizontal: CGFloat = 8
        static let vertical: CGFloat = 12
    }

    var body: some View {
        HStack(spacing: 16) {
            Image(.photoCafe)
                .resizable()
                .scaledToFill()
                .frame(width: Metric.thumbnail, height: Metric.thumbnail)
                .clipShape(RoundedRectangle(cornerRadius: MoaMapRadius.radius12))
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 8) {
                Text(name)
                    .moaTextStyle(typography.title3)
                    .foregroundStyle(colors.textNormal)
                HStack(spacing: Metric.avatarOverlap) {
                    let shown: [MoaMapAvatar.Content] = [.cat, .letter("준"), .cat]
                    ForEach(Array(shown.enumerated()), id: \.offset) { MoaMapAvatar(content: $0.element, size: Metric.avatar) }
                    MoaMapAvatar(content: .more(MyMapSample.memberCount - shown.count), size: Metric.avatar)
                }
                .accessibilityElement(children: .ignore)
                .accessibilityLabel(A11yLabel.memberCount(MyMapSample.memberCount))
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.horizontal, Metric.horizontal)
        .padding(.vertical, Metric.vertical)
        .accessibilityElement(children: .combine)
    }
}

#Preview("지도") { MyMapView() }
