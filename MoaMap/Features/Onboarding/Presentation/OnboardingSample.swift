nonisolated struct RecommendedPlace: Identifiable, Sendable {
    let id: Int
    let name: String
    let tags: [String]
}

/// 시안의 예시 값. 서버를 연결하면 이 파일을 지운다.
nonisolated enum OnboardingSample {
    static let resultBadge = "친구랑 · 숨은 곳 수집가"
    static let resultTitle = "모아 님은\n숨은 카페 수집가에요"
    static let resultDescription = "친구랑 갈 카페 지도, 바로 만들어볼까요?"
    static let firstMapName = "숨은 카페 모음"
    static let companionPlan = "친구 초대 링크"
    static let firstPlaces = "카페 추천 3곳"

    static let recommendationReason = "숨은 카페 취향으로 골랐어요"
    static let places = (1...3).map {
        RecommendedPlace(id: $0, name: "을지로 한약방 커피", tags: ["로스터리", "중구"])
    }

    static let inviteTitle = "분위기 좋은 카페 모음을 만들었어요!"
    static let inviteLink = "moamap.app/i/xcnx32"
}
