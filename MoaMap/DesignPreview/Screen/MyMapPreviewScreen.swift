import SwiftUI

private struct MapItem: Identifiable {
    let id: Int
    let avatarSize: CGFloat
    let plusStyle: PreviewPlusStyle
}

// Figma 는 4개. 스크롤 확인용으로 같은 패턴을 3번 반복한다.
private let figmaItems: [(CGFloat, PreviewPlusStyle)] = [
    (32.277, .light), (34.277, .light), (34.277, .dark), (34.277, .light),
]
private let items = (0..<3).flatMap { _ in figmaItems }.enumerated().map {
    MapItem(id: $0.offset, avatarSize: $0.element.0, plusStyle: $0.element.1)
}

/// Figma `내 지도` (node 6110:2053).
struct MyMapPreviewScreen: View {
    let onTextureButton: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            PreviewScreenTitle(text: "내 지도") { TextureLabButton(onTap: onTextureButton) }

            // 제목 영역 아래(y=110) 부터: 고양이 y=100, 요약 카드 y=132, 리스트 y=229
            ZStack(alignment: .topLeading) {
                SummaryCard()
                    .padding(.top, 32)
                    .padding(.horizontal, 20)
                Image("img_cat_map")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 146, height: 109)
                    .clipped()
                    .offset(x: -9)
            }
            .frame(maxWidth: .infinity, alignment: .topLeading)
            .frame(height: 119, alignment: .top)
            .offset(y: -10)

            VStack(spacing: 12) {
                ForEach(items) { item in
                    if item.id > 0 {
                        PreviewColor.lineNormal.frame(height: 1)
                    }
                    MapRow(item: item)
                }
            }
            .padding(.horizontal, 20)
        }
    }
}

private struct SummaryCard: View {
    var body: some View {
        Text("7명과 함께 지도 6개를 모았어요")
            .moaTextStyle(PreviewType.subtitle2)
            .foregroundStyle(PreviewColor.textNormal)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.leading, 90)
            .padding(.trailing, 20)
            .padding(.vertical, 20)
            .background {
                RoundedRectangle(cornerRadius: 12)
                    .fill(PreviewColor.white)
                    .figmaShadow(Color.black.opacity(0x0A / 255), blur: 8)
            }
    }
}

private struct MapRow: View {
    let item: MapItem

    var body: some View {
        HStack(spacing: 16) {
            Image("img_place_thumb")
                .resizable()
                .scaledToFill()
                .frame(width: 64, height: 64)
                .background(Color.white.opacity(0x4D / 255))
                .clipShape(RoundedRectangle(cornerRadius: 12))
            VStack(alignment: .leading, spacing: 8) {
                Text("주말엔 서울 맛집 투어")
                    .moaTextStyle(PreviewType.title3)
                    .foregroundStyle(PreviewColor.textNormal)
                PreviewAvatarGroup(size: item.avatarSize, plusStyle: item.plusStyle)
            }
            Spacer(minLength: 0)
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 12)
    }
}
