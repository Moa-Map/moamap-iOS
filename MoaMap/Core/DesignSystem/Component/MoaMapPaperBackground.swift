import SwiftUI

/// 화면 전체에 까는 종이 질감 배경.
struct MoaMapPaperBackground: View {
    var body: some View {
        // 시안 전용 바탕색이라 토큰에 없다.
        Color(argb: 0xFFE9_EBED)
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
