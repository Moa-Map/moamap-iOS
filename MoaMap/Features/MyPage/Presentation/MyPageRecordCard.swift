import SwiftUI

/// 올해 모은 수와 월별 막대그래프.
struct MyPageRecordCard: View {
    @Environment(\.moaColors) private var colors
    @Environment(\.moaTypography) private var typography

    private enum Metric {
        static let cat: CGFloat = 60
        static let boxRadius: CGFloat = 8
        static let boxHeight: CGFloat = 66
        static let boxInset: CGFloat = 8
        static let boxImage: CGFloat = 50
        static let chartInset: CGFloat = 16
        static let barWidth: CGFloat = 33
        static let barGap: CGFloat = 4
        static let barMaxHeight: CGFloat = 90
        static let barTopRadius: CGFloat = 8
        static let barBottomRadius: CGFloat = 4
    }

    var body: some View {
        MyPageCard(spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("\(MyPageSample.name) 님의 기록")
                        .moaTextStyle(typography.title3)
                        .foregroundStyle(colors.textNormal)
                        .accessibilityAddTraits(.isHeader)
                    Text("올해 이만큼 모았어요. 꽤 부지런했는데요?")
                        .moaTextStyle(typography.body4)
                        .foregroundStyle(colors.textAssistive)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                Image(.catMy)
                    .resizable()
                    .frame(width: Metric.cat, height: Metric.cat)
                    .accessibilityHidden(true)
            }
            LazyVGrid(columns: [GridItem(spacing: 8), GridItem()], spacing: 8) {
                ForEach(MyPageSample.records, content: record)
            }
            chart
        }
    }

    private func record(_ record: MyPageRecord) -> some View {
        HStack(spacing: 8) {
            Image(record.image)
                .resizable()
                .frame(width: Metric.boxImage, height: Metric.boxImage)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 0) {
                Text(record.value)
                    .moaTextStyle(typography.subtitle2)
                    .foregroundStyle(colors.textNormal)
                Text(record.title)
                    .moaTextStyle(typography.body4)
                    .foregroundStyle(colors.textAssistive)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(Metric.boxInset)
        .frame(minHeight: Metric.boxHeight)
        .background(colors.backgroundPrimary, in: RoundedRectangle(cornerRadius: Metric.boxRadius))
        .accessibilityElement(children: .combine)
    }

    @ViewBuilder
    private var chart: some View {
        if let best = MyPageSample.monthly.max(by: { $0.count < $1.count }) {
            VStack(spacing: 16) {
                HStack {
                    Text("월별로 담은 곳")
                        .moaTextStyle(typography.subtitle3)
                        .foregroundStyle(colors.textNormal)
                    Spacer()
                    Text("가장 많이 모은 달 · \(best.month)월")
                        .moaTextStyle(typography.body4)
                        .foregroundStyle(colors.textAssistive)
                }
                HStack(alignment: .bottom, spacing: 0) {
                    ForEach(MyPageSample.monthly) { item in
                        if item.month != MyPageSample.monthly.first?.month { Spacer(minLength: Metric.barGap) }
                        bar(item, best: best)
                    }
                }
            }
            .padding(Metric.chartInset)
            .background(colors.backgroundPrimary, in: RoundedRectangle(cornerRadius: Metric.boxRadius))
        }
    }

    private func bar(_ item: MonthlyPlaces, best: MonthlyPlaces) -> some View {
        VStack(spacing: 8) {
            UnevenRoundedRectangle(
                topLeadingRadius: Metric.barTopRadius, bottomLeadingRadius: Metric.barBottomRadius,
                bottomTrailingRadius: Metric.barBottomRadius, topTrailingRadius: Metric.barTopRadius
            )
            .fill(item.month == best.month ? colors.textAlternative : colors.lineAlternative)
            .frame(height: Metric.barMaxHeight * CGFloat(item.count) / CGFloat(max(best.count, 1)))
            Text("\(item.month)월")
                .moaTextStyle(typography.caption0)
                .foregroundStyle(colors.textAlternative)
                .lineLimit(1)
                .minimumScaleFactor(0.5)
        }
        .frame(maxWidth: Metric.barWidth)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(A11yLabel.monthlyPlaces(month: item.month, count: item.count))
    }
}
