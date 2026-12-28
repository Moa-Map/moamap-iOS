import SwiftUI

struct MyPageView: View {
    @Environment(\.moaColors) private var colors
    @Environment(\.moaTypography) private var typography

    private enum Metric {
        static let top: CGFloat = 28
        static let profile: CGFloat = 75
        static let friend: CGFloat = 50
        static let addIcon: CGFloat = 20
        static let dash: CGFloat = 4
        static let dashWidth: CGFloat = 1.5
        static let arrow: CGFloat = 16
    }

    var body: some View {
        MoaMapTabScreen {
            MoaMapLogoBar(icon: .iconSetting, label: A11yLabel.settings) {}
        } content: {
            VStack(spacing: 20) {
                profile
                VStack(spacing: 12) {
                    friends
                    MyPageRecordCard()
                    tastes
                }
            }
            .padding(.top, Metric.top)
        }
    }

    private var profile: some View {
        HStack(spacing: 12) {
            MoaMapAvatar(content: .cat, size: Metric.profile)
            VStack(alignment: .leading, spacing: 4) {
                Text(MyPageSample.name)
                    .moaTextStyle(typography.title2)
                    .foregroundStyle(colors.textNormal)
                Text(MyPageSample.userID)
                    .moaTextStyle(typography.body1)
                    .foregroundStyle(colors.textAlternative)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .accessibilityElement(children: .combine)
            MoaMapButton(title: "편집", size: .small) {}
        }
    }

    private var friends: some View {
        MyPageCard(spacing: 19) {
            HStack(spacing: 8) {
                cardTitle("친구")
                Text("\(MyPageSample.friendCount)")
                    .moaTextStyle(typography.subtitle3)
                    .foregroundStyle(colors.textAssistive)
                Spacer()
                linkButton("전체보기")
            }
            HStack(alignment: .top, spacing: 0) {
                Button {} label: {
                    friendCell("친구 추가") {
                        Image(.iconAdd)
                            .resizable()
                            .frame(width: Metric.addIcon, height: Metric.addIcon)
                            .foregroundStyle(colors.textNormal)
                            .frame(width: Metric.friend, height: Metric.friend)
                            .background(colors.lineNormal, in: Circle())
                            .overlay {
                                Circle().strokeBorder(
                                    colors.textDisable,
                                    style: StrokeStyle(lineWidth: Metric.dashWidth, dash: [Metric.dash, Metric.dash])
                                )
                            }
                    }
                }
                .buttonStyle(.plain)
                ForEach(Array(MyPageSample.friends.enumerated()), id: \.offset) { _, friend in
                    friendCell(friend.name) {
                        MoaMapAvatar(content: friend.avatar, size: Metric.friend, border: colors.lineNormal)
                    }
                }
            }
        }
    }

    private func friendCell(_ name: String, @ViewBuilder avatar: () -> some View) -> some View {
        VStack(spacing: 4) {
            avatar()
            Text(name)
                .moaTextStyle(typography.body3)
                .foregroundStyle(colors.textNormal)
                .lineLimit(1)
                .minimumScaleFactor(0.5)
        }
        .frame(maxWidth: .infinity)
        .contentShape(Rectangle())
    }

    private var tastes: some View {
        MyPageCard(spacing: 19) {
            HStack {
                cardTitle("내 지도 취향")
                Spacer()
                linkButton("다시 고르기")
            }
            FlowLayout(horizontalSpacing: 4, verticalSpacing: 4) {
                ForEach(MyPageSample.tastes, id: \.self) { MoaMapChipLabel(title: $0, isSelected: true) }
            }
        }
    }

    private func cardTitle(_ title: String) -> some View {
        Text(title)
            .moaTextStyle(typography.title3)
            .foregroundStyle(colors.textNormal)
            .accessibilityAddTraits(.isHeader)
    }

    private func linkButton(_ title: String) -> some View {
        Button {} label: {
            HStack(spacing: 4) {
                Text(title).moaTextStyle(typography.body4)
                Image(.iconArrowRight)
                    .resizable()
                    .frame(width: Metric.arrow, height: Metric.arrow)
                    .accessibilityHidden(true)
            }
            .foregroundStyle(colors.textAssistive)
            .contentShape(MinimumTapArea())
        }
        .buttonStyle(.plain)
    }
}

/// 마이 탭의 흰 카드.
struct MyPageCard<Content: View>: View {
    let spacing: CGFloat
    @ViewBuilder let content: Content
    private let inset: CGFloat = 16

    var body: some View {
        VStack(alignment: .leading, spacing: spacing) { content }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(inset)
            .moaSurface()
    }
}

#Preview("마이") { MyPageView() }
