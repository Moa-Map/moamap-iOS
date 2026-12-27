import SwiftUI
import Testing
@testable import MoaMap

@MainActor
private func fittingSize(_ view: some View, width: CGFloat = 1000) -> CGSize {
    UIHostingController(rootView: view).sizeThatFits(in: CGSize(width: width, height: 1000))
}

/// 아이콘을 넣어도, 비활성이어도 시안의 높이가 그대로여야 한다.
@MainActor
@Test(arguments: MoaMapButton.Size.allCases)
func 버튼_높이가_시안과_같다(size: MoaMapButton.Size) {
    #expect(fittingSize(MoaMapButton(title: "버튼", size: size) {}).height == size.height)
    #expect(fittingSize(MoaMapButton(title: "버튼", icon: .iconAdd, size: size) {}).height == size.height)
    #expect(fittingSize(MoaMapButton(title: "버튼", icon: .iconAdd, size: size) {}.disabled(true)).height == size.height)
}

@MainActor
@Test
func 폭_채움을_켤_때만_주어진_폭을_채운다() {
    #expect(fittingSize(MoaMapButton(title: "버튼", fillsWidth: true) {}, width: 353).width == 353)
    #expect(fittingSize(MoaMapButton(title: "버튼") {}, width: 353).width < 100)
}

@Test
func 눌리는_영역은_44보다_작을_때만_넓힌다() {
    let small = MinimumTapArea().path(in: CGRect(x: 0, y: 0, width: 30, height: 24)).boundingRect
    #expect(small == CGRect(x: -7, y: -10, width: 44, height: 44))

    let large = CGRect(x: 0, y: 0, width: 353, height: 54)
    #expect(MinimumTapArea().path(in: large).boundingRect == large)
}

@Test
func 그림자_번짐은_시안_값의_절반이다() {
    #expect(MoaMapShadow.default.radius == 2)
    #expect(MoaMapShadow.button.radius == 5)
    #expect(MoaMapShadow.floating.radius == 15)
    #expect(MoaMapShadow.floating.y == 10)
}
