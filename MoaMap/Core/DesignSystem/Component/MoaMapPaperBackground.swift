import SwiftUI

/// 화면 전체에 까는 종이 질감 배경.
struct MoaMapPaperBackground: View {
    /// 시안 전용 바탕색이라 토큰에 없다.
    static let base = Color(argb: 0xFFE9_EBED)

    var body: some View {
        Self.base
            .overlay {
                Image(decorative: "bg-paper")
                    .resizable()
                    .scaledToFill()
                    .opacity(0.4)
            }
            .clipped()
            .ignoresSafeArea()
    }
}
