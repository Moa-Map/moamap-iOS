import SwiftUI

private struct Photo {
    let image: String
    let label: Bool
    var placeholder: Color?
}

private struct Album: Identifiable {
    let id: Int
    let tint: Color
    let photos: [Photo]
}

private let figmaAlbums: [(Color, [Photo])] = [
    (PreviewColor.albumGreen, [
        Photo(image: "img_photo_1", label: true), Photo(image: "img_photo_2", label: false),
        Photo(image: "img_photo_3", label: true), Photo(image: "img_photo_4", label: true),
    ]),
    (PreviewColor.albumMint, [
        Photo(image: "img_photo_5", label: true), Photo(image: "img_photo_6", label: false),
        Photo(image: "img_photo_7", label: true), Photo(image: "img_photo_8", label: true),
    ]),
    (PreviewColor.albumPink, [
        Photo(image: "img_photo_9", label: true, placeholder: PreviewColor.photoPlaceholderGreen),
        Photo(image: "img_photo_10", label: false, placeholder: PreviewColor.photoPlaceholderGreen),
        Photo(image: "img_photo_11", label: true, placeholder: PreviewColor.photoPlaceholderGreen),
        Photo(image: "img_photo_12", label: true, placeholder: PreviewColor.photoPlaceholderGreen),
    ]),
]
// Figma 는 3개. 스크롤 확인용으로 2번 반복.
private let albums = (0..<2).flatMap { _ in figmaAlbums }.enumerated().map {
    Album(id: $0.offset, tint: $0.element.0, photos: $0.element.1)
}

/// Figma `로그` (node 6110:2166).
struct LogPreviewScreen: View {
    let onTextureButton: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            PreviewScreenTitle(text: "로그") { TextureLabButton(onTap: onTextureButton) }

            // Figma y=110 → 297(앨범 시작): 통계(139), 고양이(104), 보기 전환(227)
            ZStack(alignment: .topLeading) {
                Stats()
                    .padding(.leading, 36)
                    .padding(.top, 29)
                Image("img_cat_log")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 139, height: 104)
                    .clipped()
                    .offset(x: -13, y: -6)
                    .frame(maxWidth: .infinity, alignment: .topTrailing)
                ViewToggle()
                    .padding(.trailing, 20)
                    .padding(.top, 117)
                    .frame(maxWidth: .infinity, alignment: .topTrailing)
            }
            .frame(maxWidth: .infinity, alignment: .topLeading)
            .frame(height: 187, alignment: .top)

            // Figma 컨테이너 높이(204.66)보다 내용이 약 5 높아서, 실제 간격은 16 - 5 = 11
            VStack(spacing: 11) {
                ForEach(albums) { AlbumCard(album: $0) }
            }
            .padding(.horizontal, 20)
        }
    }
}

private struct Stats: View {
    var body: some View {
        HStack(spacing: 32) {
            StatItem(label: "사진", value: "14장")
            PreviewColor.lineAlternative.frame(width: 1)
            StatItem(label: "이번 달 방문", value: "10곳")
        }
        .fixedSize(horizontal: false, vertical: true)
    }
}

private struct StatItem: View {
    let label: String
    let value: String

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(label).moaTextStyle(PreviewType.subtitle3)
            Text(value).moaTextStyle(PreviewType.title1)
        }
        .foregroundStyle(PreviewColor.textNormal)
        .padding(.horizontal, 2)
    }
}

private struct ViewToggle: View {
    var body: some View {
        HStack(spacing: 0) {
            Image("ic_toggle_list").resizable().scaledToFit().accessibilityLabel("목록 보기")
            Image("ic_toggle_calendar").resizable().scaledToFit().accessibilityLabel("달력 보기")
        }
        .frame(height: 40)
    }
}

// 사진 4장의 배치 (Figma 회전 래퍼의 위치/크기와 회전각)
private struct PhotoSlot {
    let x: CGFloat, y: CGFloat, w: CGFloat, h: CGFloat, rotation: Double
}
private let photoSlots = [
    PhotoSlot(x: 0, y: 0, w: 97.762, h: 106.662, rotation: -6),
    PhotoSlot(x: 79.2, y: 2.83, w: 91.367, h: 101.011, rotation: -2),
    PhotoSlot(x: 155.2, y: 2.82, w: 91.367, h: 101.011, rotation: 2),
    PhotoSlot(x: 228, y: 0, w: 97.762, h: 106.662, rotation: 6),
]
private let stackWidth: CGFloat = 325.762
private let stackHeight: CGFloat = 106.662
private let cardOverlap: CGFloat = 40
private let cardHeight: CGFloat = 92

private struct AlbumCard: View {
    let album: Album

    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                PhotoStack(album: album)
                    .frame(maxHeight: .infinity, alignment: .top)
                GlassCard(album: album)
                    .frame(maxHeight: .infinity, alignment: .bottom)
            }
            .frame(maxWidth: .infinity)
            .frame(height: stackHeight - cardOverlap + cardHeight)

            VStack(spacing: 0) {
                Text("숭실대 맛도리 모음집")
                    .moaTextStyle(PreviewType.title3)
                    .foregroundStyle(PreviewColor.textNormal)
                    .multilineTextAlignment(.center)
                Text("사진 6장")
                    .moaTextStyle(PreviewType.subtitle3)
                    .foregroundStyle(PreviewColor.textAssistive)
            }
        }
    }
}

private struct PhotoStack: View {
    let album: Album

    var body: some View {
        ZStack(alignment: .topLeading) {
            ForEach(photoSlots.indices, id: \.self) { index in
                let slot = photoSlots[index]
                PhotoTile(photo: album.photos[index])
                    .rotationEffect(.degrees(slot.rotation))
                    .frame(width: slot.w, height: slot.h)
                    .offset(x: slot.x, y: slot.y)
            }
        }
        .frame(width: stackWidth, height: stackHeight, alignment: .topLeading)
    }
}

private struct PhotoTile: View {
    let photo: Photo

    var body: some View {
        ZStack(alignment: .topLeading) {
            (photo.placeholder ?? .clear)
            Image(photo.image)
                .resizable()
                .scaledToFill()
                .frame(width: 88, height: 98)
                .clipped()
            if photo.label {
                Text("사진")
                    .moaTextStyle(PreviewType.pretendard(13, bold: true))
                    .foregroundStyle(PreviewColor.photoLabel)
                    .offset(x: 32, y: 41)
            }
        }
        .frame(width: 88, height: 98)
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .background {
            RoundedRectangle(cornerRadius: 12)
                .fill(photo.placeholder ?? PreviewColor.white)
                .figmaShadow(Color(previewHex: 0x232D37, opacity: 0x14 / 255), blur: 12, y: 4)
        }
    }
}

/// 사진 아래쪽을 덮는 유리 카드. Figma: backdrop-blur 10 + 40% 색.
/// 카드 뒤에 겹친 사진만 흐리게 보이면 되므로, 같은 사진 묶음을 카드 안에 한 번 더 그려서 블러한다.
private struct GlassCard: View {
    let album: Album

    var body: some View {
        ZStack(alignment: .top) {
            // 블러된 종이 배경 ≈ 바탕색 (텍스처는 블러되면 거의 단색이 됨)
            PreviewColor.paperBase
            PhotoStack(album: album)
                .offset(y: cardOverlap - stackHeight)
                .blur(radius: 10)
            album.tint
            Image("img_paw")
                .resizable()
                .frame(width: 33, height: 33)
                .padding(.top, 5.67)
                .padding(.trailing, 35.12)
                .frame(maxWidth: .infinity, alignment: .topTrailing)
        }
        .frame(maxWidth: .infinity)
        .frame(height: cardHeight)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .background {
            RoundedRectangle(cornerRadius: 20)
                .fill(PreviewColor.paperBase)
                .figmaShadow(Color.black.opacity(0x0D / 255), blur: 4)
        }
    }
}
