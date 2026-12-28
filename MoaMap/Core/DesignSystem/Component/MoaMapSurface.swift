import SwiftUI

extension View {
    /// 흰 바탕. 카드가 기본이고, 둥근 버튼은 모양을 넘긴다.
    func moaSurface(in shape: some Shape = RoundedRectangle(cornerRadius: MoaMapRadius.radius12), hasShadow: Bool = false) -> some View {
        background {
            if hasShadow {
                shape.fill(MoaMapPrimitiveColors.white).moaShadow(.default)
            } else {
                shape.fill(MoaMapPrimitiveColors.white)
            }
        }
    }
}
