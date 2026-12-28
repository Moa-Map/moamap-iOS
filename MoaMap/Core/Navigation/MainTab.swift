nonisolated enum MainTab: String, CaseIterable, Identifiable {
    case home
    case map
    case log
    case my

    var id: Self { self }

    var title: String {
        switch self {
        case .home: "홈"
        case .map: "지도"
        case .log: "로그"
        case .my: "마이"
        }
    }

    /// 화면 위 큰 제목. 탭 이름과 다른 것은 지도뿐이다.
    var screenTitle: String { self == .map ? "내 지도" : title }

    var iconName: String { "tab-\(rawValue)" }
}
