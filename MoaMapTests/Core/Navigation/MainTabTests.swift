import Testing
import UIKit
@testable import MoaMap

@Test
func 탭은_홈_지도_로그_마이_순서다() {
    #expect(MainTab.allCases.map(\.title) == ["홈", "지도", "로그", "마이"])
}

@Test
func 지도_탭만_화면_제목이_탭_이름과_다르다() {
    #expect(MainTab.allCases.map(\.screenTitle) == ["홈", "내 지도", "로그", "마이"])
}

/// 이미지 이름이 문자열이라 어긋나도 빌드는 된다. 빈 탭이 되기 전에 여기서 잡는다.
@Test(arguments: MainTab.allCases)
func 탭_아이콘을_이름으로_찾을_수_있다(tab: MainTab) {
    #expect(UIImage(named: tab.iconName) != nil, "아이콘을 찾지 못했다: \(tab.iconName)")
}
