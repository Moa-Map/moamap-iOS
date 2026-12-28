import SwiftUI

/// 하단 탭 네 화면의 틀. `bar` 는 고정이고 `content` 만 하단 탭 뒤로 스크롤된다.
struct MoaMapTabScreen<Bar: View, Content: View>: View {
    @ViewBuilder let bar: Bar
    @ViewBuilder let content: Content

    var body: some View {
        VStack(spacing: 0) {
            bar
            ScrollView {
                content
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 20)
                    // 떠 있는 하단 탭(56)과 그 아래 20 에 가려지지 않게 비운다.
                    .padding(.bottom, 100)
            }
            .scrollIndicators(.hidden)
        }
        .background { MoaMapPaperBackground() }
    }
}

/// 글자 로고와 오른쪽 둥근 버튼이 있는 상단 바.
struct MoaMapLogoBar: View {
    let icon: ImageResource
    let label: String
    let action: () -> Void
    @Environment(\.moaColors) private var colors

    var body: some View {
        HStack {
            Image(.logoText)
                .resizable()
                .frame(width: 123, height: 34)
                .accessibilityHidden(true)
            Spacer()
            Button(action: action) {
                Image(icon)
                    .resizable()
                    .frame(width: 24, height: 24)
                    .foregroundStyle(colors.textNormal)
                    .frame(width: 44, height: 44)
                    .moaFloatingBackground(in: Circle())
                    .contentShape(Circle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel(label)
        }
        .padding(.leading, 20)
        .padding(.trailing, 16)
        .frame(height: 52)
        .padding(.top, 10)
        .zIndex(1)
    }
}

/// 큰 제목만 있는 상단 바.
struct MoaMapTitleBar: View {
    let title: String
    @Environment(\.moaColors) private var colors
    @Environment(\.moaTypography) private var typography

    var body: some View {
        Text(title)
            .moaTextStyle(typography.title1)
            .foregroundStyle(colors.textNormal)
            .accessibilityAddTraits(.isHeader)
            .frame(maxWidth: .infinity, minHeight: 60, alignment: .leading)
            .padding(.horizontal, 20)
    }
}
