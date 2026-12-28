nonisolated enum PlaceType: CaseIterable, Sendable {
    case cafe, food, culture, travel, nature, shopping, other

    var title: String {
        switch self {
        case .cafe: "카페"
        case .food: "맛집"
        case .culture: "전시 · 문화 공간"
        case .travel: "여행지 · 휴양지"
        case .nature: "자연 · 산책 명소"
        case .shopping: "쇼핑 · 편집숍"
        case .other: "그 외"
        }
    }
}

nonisolated enum PlacePreference: CaseIterable, Sendable {
    case mood, experience, hotPlace, hidden, comfortable

    var title: String {
        switch self {
        case .mood: "분위기가 좋은 곳"
        case .experience: "특별한 경험을 할 수 있는 곳"
        case .hotPlace: "요즘 인기 있는 핫플"
        case .hidden: "아는 사람만 아는 숨은 장소"
        case .comfortable: "오래 머물고 싶은 편안한 곳"
        }
    }
}

nonisolated enum Companion: CaseIterable, Sendable {
    case alone, friend, lover, other

    var title: String {
        switch self {
        case .alone: "혼자"
        case .friend: "친구"
        case .lover: "연인"
        case .other: "기타"
        }
    }
}
