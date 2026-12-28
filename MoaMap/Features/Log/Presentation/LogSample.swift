import SwiftUI

struct LogAlbum: Identifiable {
    let id: Int
    let name: String
    let photoCount: Int
    let photos: [ImageResource]
    let tint: Color
}

/// 시안의 예시 값. 서버를 연결하면 이 파일을 지운다.
enum LogSample {
    static let photoCount = 14
    static let monthlyVisits = 10

    /// 시안의 앨범 색. 토큰에 없다.
    private static let tints = [Color(argb: 0x66CD_E4CE), Color(argb: 0x66CA_F7F5), Color(argb: 0x66EA_AFAB)]
    private static let photos: [[ImageResource]] = [
        [.logPhoto1, .logPhoto2, .logPhoto3, .logPhoto4],
        [.logPhoto5, .logPhoto6, .logPhoto7, .logPhoto8],
        [.logPhoto9, .logPhoto10, .logPhoto11, .logPhoto12],
    ]
    static let albums = zip(photos, tints).enumerated().map {
        LogAlbum(id: $0.offset, name: "숭실대 맛도리 모음집", photoCount: 6, photos: $0.element.0, tint: $0.element.1)
    }
}
