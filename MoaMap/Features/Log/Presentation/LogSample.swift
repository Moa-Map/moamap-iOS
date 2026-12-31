import SwiftUI

struct LogAlbum: Identifiable {
    let id: Int
    let name: String
    let photoCount: Int
    let photos: [(image: ImageResource, frame: CGRect)]
    let tint: AlbumTint
}

struct LogAlbumRow: Identifiable {
    let id: Int
    let albums: [LogAlbum]

    /// 가장 높이 올라온 사진에 맞춰 줄의 앨범들이 아래를 맞춘다.
    var overhang: CGFloat {
        -(albums.flatMap(\.photos).map(\.frame.minY).min() ?? 0)
    }
}

/// 시안의 예시 값. 서버를 연결하면 이 파일을 지운다.
enum LogSample {
    static let photoCount = 14
    static let monthlyVisits = 10

    private static let onePhoto: [(image: ImageResource, frame: CGRect)] = [
        (.albumPhoto1, CGRect(x: 27.5, y: -27.5, width: 96.25, height: 125)),
    ]
    private static let twoPhotos: [(image: ImageResource, frame: CGRect)] = [
        (.albumPhoto2, CGRect(x: 6.25, y: -33.75, width: 90.93, height: 110.13)),
        (.albumPhoto3, CGRect(x: 46.25, y: -22.5, width: 95.17, height: 115.27)),
    ]
    private static let threePhotos = twoPhotos + [
        (image: .albumPhoto4, frame: CGRect(x: 36.25, y: -37.5, width: 80.55, height: 104.47)),
    ]

    static let rows = [
        LogAlbumRow(id: 0, albums: [album(0, onePhoto, .pink), album(1, twoPhotos, .orange)]),
        LogAlbumRow(id: 1, albums: [album(2, threePhotos, .mint), album(3, [], .purple)]),
        LogAlbumRow(id: 2, albums: [album(4, onePhoto, .pink), album(5, twoPhotos, .orange)]),
    ]

    private static func album(_ id: Int, _ photos: [(image: ImageResource, frame: CGRect)], _ tint: AlbumTint) -> LogAlbum {
        LogAlbum(id: id, name: "숭실대 맛도리 모음집", photoCount: 6, photos: photos, tint: tint)
    }
}
