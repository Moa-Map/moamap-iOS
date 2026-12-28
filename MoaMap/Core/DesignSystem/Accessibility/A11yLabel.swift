/// 보이는 글자만으로 이름이 안 되는 요소의 접근성 이름.
/// 문구는 여기에만 쓰고, 키와 문구를 Android 의 `A11yLabels.kt` 와 똑같이 맞춘다.
nonisolated enum A11yLabel {
    static let back = "뒤로가기"
    static let clearText = "입력 지우기"
    static let loginGoogle = "구글로 로그인"
    static let loginKakao = "카카오로 로그인"
    static let mapNameInput = "지도 이름"
    static let inviteToggle = "친구랑 같이 쓰기"
    static let copyInviteLink = "초대 링크 복사"
    static let notifications = "알림"
    static let settings = "설정"
    static let listView = "목록 보기"
    static let calendarView = "달력 보기"

    static func addPlace(placeName: String) -> String { "\(placeName) 담기" }
    static func removePlace(placeName: String) -> String { "\(placeName) 담기 취소" }
    static func viewTerm(title: String) -> String { "\(title) 보기" }
    static func viewCollection(title: String) -> String { "\(title) 보기" }
    static func memberCount(_ count: Int) -> String { "\(count)명 함께" }
    static func monthlyPlaces(month: Int, count: Int) -> String { "\(month)월 \(count)곳" }
    static func onboardingStep(current: Int, total: Int) -> String { "\(total)단계 중 \(current)단계" }
}
