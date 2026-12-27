import SwiftUI

/// 모서리. 값은 design-system 저장소 v3.0.0 `tokens/primitive/radius.json`.
/// 완전히 둥근 모서리(`full`)는 숫자 대신 `Capsule()` 을 쓴다.
nonisolated enum MoaMapRadius {
    static let radius12: CGFloat = 12
    static let radius16: CGFloat = 16
}

/// 그림자. 값은 design-system 저장소 v3.0.0 `tokens/semantic/shadow.json`.
nonisolated struct MoaMapShadow: Sendable {
    let color: Color
    let radius: CGFloat
    let y: CGFloat

    /// 시안의 blur 는 SwiftUI radius 의 두 배다.
    private init(argb: UInt32, blur: CGFloat, y: CGFloat = 0) {
        color = Color(argb: argb)
        radius = blur / 2
        self.y = y
    }

    static let `default` = MoaMapShadow(argb: 0x0D00_0000, blur: 4)
    static let button = MoaMapShadow(argb: 0x1A00_0000, blur: 10)
    static let floating = MoaMapShadow(argb: 0x2423_2D37, blur: 30, y: 10)
    /// `floating` 의 두 번째 겹. 번짐 없이 1 만큼 퍼지기만 해 그림자 대신 바깥 테두리로 그린다.
    static let floatingOutline = Color(argb: 0x0A17_1817)
}

extension View {
    func moaShadow(_ shadow: MoaMapShadow) -> some View {
        self.shadow(color: shadow.color, radius: shadow.radius, y: shadow.y)
    }
}

/// 떠 있는 바와 둥근 버튼이 함께 쓰는, 뒤가 비쳐 보이는 배경.
private struct FloatingBackground<S: InsettableShape>: ViewModifier {
    let shape: S
    @Environment(\.moaColors) private var colors

    func body(content: Content) -> some View {
        content
            .background(colors.backgroundFloating, in: shape)
            // 시안은 흐림 10 이지만 SwiftUI 는 흐림 세기를 정할 수 없어 가장 옅은 재질로 대신한다.
            .background(.ultraThinMaterial, in: shape)
            .background { shadow }
    }

    /// 배경이 비쳐 보이므로 그림자를 바깥에만 남긴다. 안쪽까지 깔리면 어두워진다.
    private var shadow: some View {
        shape
            .fill(.black)
            .moaShadow(.floating)
            .overlay { shape.blendMode(.destinationOut) }
            .compositingGroup()
            .overlay { shape.inset(by: -0.5).stroke(MoaMapShadow.floatingOutline, lineWidth: 1) }
    }
}

extension View {
    func moaFloatingBackground(in shape: some InsettableShape) -> some View {
        modifier(FloatingBackground(shape: shape))
    }
}
