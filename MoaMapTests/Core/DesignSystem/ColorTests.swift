import SwiftUI
import Testing
import UIKit
@testable import MoaMap

private func components(_ color: Color) -> (r: Int, g: Int, b: Int, a: Int) {
    var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
    UIColor(color).getRed(&r, green: &g, blue: &b, alpha: &a)
    return (Int((r * 255).rounded()),
            Int((g * 255).rounded()),
            Int((b * 255).rounded()),
            Int((a * 255).rounded()))
}

@Test
func V3_원색_값을_그대로_읽는다() {
    #expect(components(MoaMapV3PrimitiveColors.primary950) == (0x0C, 0x0D, 0x0D, 0xFF))
    #expect(components(MoaMapV3PrimitiveColors.backgroundDim) == (0x00, 0x00, 0x00, 0x33))
}

@Test
func V3_의미_색이_원색을_가리킨다() {
    #expect(components(MoaMapV3Colors.light.textNormal) == components(MoaMapV3PrimitiveColors.primary950))
    #expect(components(MoaMapV3Colors.light.lineNormal) == components(MoaMapV3PrimitiveColors.primary50))
    #expect(components(MoaMapV3Colors.light.lineAlternative) == components(MoaMapV3PrimitiveColors.primary100))
}
