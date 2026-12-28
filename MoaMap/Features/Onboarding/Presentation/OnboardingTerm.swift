/// 로그인 뒤 동의를 받는 항목. 서버를 연결하면 받은 목록으로 바꾼다.
nonisolated enum OnboardingTerm: CaseIterable, Hashable, Sendable {
    case service, privacy, location, age, recommendation, marketing

    static let required = Set(allCases.filter(\.isRequired))

    var isRequired: Bool {
        switch self {
        case .service, .privacy, .location, .age: true
        case .recommendation, .marketing: false
        }
    }

    var title: String {
        switch self {
        case .service: "서비스 이용약관"
        case .privacy: "개인정보 수집 · 이용 동의"
        case .location: "위치기반 서비스 이용약관"
        case .age: "만 14세 이상입니다"
        case .recommendation: "활동 기록으로 장소 추천"
        case .marketing: "마케팅 정보 받기"
        }
    }

    /// 아직 전문이 없는 항목은 `nil` 이고, 화면에 보기 버튼이 나오지 않는다.
    var document: TermsDocument? {
        switch self {
        case .service: .service
        case .privacy: .privacy
        case .location: .location
        case .age, .recommendation, .marketing: nil
        }
    }
}
