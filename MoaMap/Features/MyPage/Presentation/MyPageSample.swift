import SwiftUI

struct MyPageRecord: Identifiable {
    let value: String
    let title: String
    let image: ImageResource
    var id: String { title }
}

nonisolated struct MonthlyPlaces: Identifiable, Sendable {
    let month: Int
    let count: Int
    var id: Int { month }
}

/// 시안의 예시 값. 서버를 연결하면 이 파일을 지운다.
enum MyPageSample {
    static let name = "모아"
    static let userID = "@moa_10cnc"

    static let friendCount = 7
    static let friends: [(name: String, avatar: MoaMapAvatar.Content)] = [
        ("중희", .letter("중")), ("도현", .cat), ("정운", .cat), ("정운", .cat),
    ]

    static let records = [
        MyPageRecord(value: "38곳", title: "모은 장소", image: .myPlaces),
        MyPageRecord(value: "24개", title: "남긴 메모", image: .myMemos),
        MyPageRecord(value: "14장", title: "붙인 사진", image: .myPhotos),
        MyPageRecord(value: "7명", title: "함께한 친구", image: .myFriends),
    ]

    static let monthly = [(5, 3), (6, 5), (7, 2), (8, 6), (9, 5), (10, 9), (11, 7)].map {
        MonthlyPlaces(month: $0.0, count: $0.1)
    }

    static let tastes = [
        PlaceType.food.title, PlaceType.travel.title, PlacePreference.hotPlace.title, Companion.alone.title,
    ]
}
