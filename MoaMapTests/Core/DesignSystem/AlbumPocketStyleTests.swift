import CoreGraphics
import Testing
@testable import MoaMap

/// 번호와 이름이 어긋나면 디자이너가 다른 시안을 고르게 된다.
@Test
func 시안_번호와_이름이_Figma_순서와_같다() {
    #expect(AlbumPocketStyle.allCases.map(\.rawValue) == [1, 2, 3, 4])
    #expect(AlbumPocketStyle.allCases.map(\.name) == ["반투명", "fill", "fill+background", "background"])
}

@Test @MainActor
func 앨범_줄은_가장_높이_올라온_사진에_맞춘다() {
    #expect(LogSample.rows.map { $0.overhang } == [33.75, 37.5, 33.75])
}
