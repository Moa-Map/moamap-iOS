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

    var iconName: String { "V3/tab-\(rawValue)" }
}
