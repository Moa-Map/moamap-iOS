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
func 원색_값을_그대로_읽는다() {
    #expect(components(MoaMapPrimitiveColors.primary950) == (0x0C, 0x0D, 0x0D, 0xFF))
    #expect(components(MoaMapPrimitiveColors.backgroundDim) == (0x00, 0x00, 0x00, 0x33))
    #expect(components(MoaMapColors.light.backgroundFloating) == (0xFF, 0xFF, 0xFF, 0x66))
}

@Test
func 의미_색이_원색을_가리킨다() {
    #expect(components(MoaMapColors.light.textNormal) == components(MoaMapPrimitiveColors.primary950))
    #expect(components(MoaMapColors.light.lineNormal) == components(MoaMapPrimitiveColors.primary50))
    #expect(components(MoaMapColors.light.lineAlternative) == components(MoaMapPrimitiveColors.primary100))
}
