import SwiftUI
import UIKit

/// Figma `배경 선택` 섹션의 1·3·5번 시안. figmaOpacity 는 Figma 에서 텍스처 이미지에 걸린 투명도.
enum PaperTexture: CaseIterable, Identifiable {
    case grain, fiber, fleck, none

    var id: Self { self }

    var label: String {
        switch self {
        case .grain: "1번"
        case .fiber: "3번"
        case .fleck: "5번"
        case .none: "없음"
        }
    }

    var description: String {
        switch self {
        case .grain: "고운 종이 입자"
        case .fiber: "한지 섬유결"
        case .fleck: "티끌 섞인 종이"
        case .none: "단색 비교용"
        }
    }

    var imageName: String? {
        switch self {
        case .grain: "texture_1"
        case .fiber: "texture_3"
        case .fleck: "texture_5"
        case .none: nil
        }
    }

    var figmaOpacity: Double {
        switch self {
        case .grain, .fiber: 0.40
        case .fleck: 0.30
        case .none: 0
        }
    }
}

/// 실기기에서 디자이너가 조절하는 질감 설정.
@MainActor @Observable
final class TextureSettings {
    private(set) var texture = PaperTexture.grain
    var opacity = PaperTexture.grain.figmaOpacity
    /// 1 = Figma 와 같은 크기(화면을 꽉 채우는 cover). 작을수록 입자가 작아지고 반복된다.
    var scale = 1.0

    func select(_ texture: PaperTexture) {
        self.texture = texture
        opacity = texture.figmaOpacity
    }

    func reset() {
        select(texture)
        scale = 1
    }
}

/// 바탕색 위에 텍스처를 Figma 와 같은 방식(object-cover, 투명도)으로 깐다.
/// 스크롤 콘텐츠의 배경으로 넣어 질감이 콘텐츠와 함께 움직인다.
/// cover 배율과 가운데 정렬은 콘텐츠가 아니라 화면(viewport) 크기 기준이다.
/// 이미지가 이음새 없는 타일이 아니라서, 화면을 넘는 부분은 뒤집어 이어 붙인다(거울 반복).
struct PaperTextureLayer: View {
    let settings: TextureSettings
    let viewport: CGSize
    /// 콘텐츠 좌표에서 그릴 범위. 위아래로 튕기는 구간까지 덮도록 콘텐츠보다 넓게 받는다.
    let area: ClosedRange<CGFloat>

    var body: some View {
        ZStack(alignment: .topLeading) {
            PreviewColor.paperBase
            if let image = settings.texture.imageName.flatMap(UIImage.init(named:)), settings.opacity > 0 {
                tiles(image)
                    .opacity(settings.opacity)
            }
        }
        .frame(width: viewport.width, height: area.upperBound - area.lowerBound)
        .clipped()
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }

    private func tiles(_ image: UIImage) -> some View {
        let imageSize = image.size
        let cover = max(viewport.width / imageSize.width, viewport.height / imageSize.height)
        let s = cover * settings.scale
        let cellSize = CGSize(width: imageSize.width * s, height: imageSize.height * s)
        let origin = CGPoint(x: (viewport.width - cellSize.width) / 2, y: (viewport.height - cellSize.height) / 2)
        let columns = Int(floor((0 - origin.x) / cellSize.width))...Int(floor((viewport.width - origin.x) / cellSize.width))
        let rows = Int(floor((area.lowerBound - origin.y) / cellSize.height))...Int(floor((area.upperBound - origin.y) / cellSize.height))
        let cells = rows.flatMap { row in columns.map { TextureCell(column: $0, row: row) } }

        return ForEach(cells) { cell in
            Image(uiImage: image)
                .resizable()
                .interpolation(.high)
                .frame(width: cellSize.width, height: cellSize.height)
                .scaleEffect(x: cell.column.isMultiple(of: 2) ? 1 : -1, y: cell.row.isMultiple(of: 2) ? 1 : -1)
                .offset(
                    x: origin.x + CGFloat(cell.column) * cellSize.width,
                    y: origin.y + CGFloat(cell.row) * cellSize.height - area.lowerBound
                )
        }
    }
}

private struct TextureCell: Hashable, Identifiable {
    let column: Int
    let row: Int
    var id: Self { self }
}
