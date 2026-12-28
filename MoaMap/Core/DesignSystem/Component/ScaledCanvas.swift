import SwiftUI

/// 시안의 좌표 그대로 그린 그림을 주어진 폭에 맞춰 통째로 늘리거나 줄인다.
struct ScaledCanvas<Content: View>: View {
    let width: CGFloat
    let height: CGFloat
    @ViewBuilder let content: Content

    var body: some View {
        Color.clear
            .aspectRatio(width / height, contentMode: .fit)
            .overlay {
                GeometryReader { proxy in
                    ZStack(alignment: .topLeading) { content }
                        .frame(width: width, height: height, alignment: .topLeading)
                        .scaleEffect(proxy.size.width / width, anchor: .topLeading)
                }
            }
    }
}
