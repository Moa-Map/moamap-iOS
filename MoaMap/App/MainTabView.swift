import SwiftUI

/// 네 탭은 예시 값을 보여 주는 화면이다.
/// shortcut: 갈 화면이 없는 버튼은 눌러도 반응이 없다, 그 화면을 만들 때 연결한다.
struct MainTabView: View {
    @State private var selection = MainTab.home

    var body: some View {
        // 탭을 오가도 각 화면의 상태가 남도록 시스템 TabView 를 쓰고 바만 새로 그린다.
        TabView(selection: $selection) {
            ForEach(MainTab.allCases) { tab in
                screen(tab)
                    .toolbar(.hidden, for: .tabBar)
                    .tag(tab)
            }
        }
        .overlay(alignment: .bottom) {
            // 시안은 홈 인디케이터와 상관없이 화면 맨 아래에서 20 띄운다.
            MoaMapBottomBar(selection: $selection)
                .padding(.horizontal, 20)
                .padding(.bottom, 20)
                .ignoresSafeArea(edges: .bottom)
        }
    }

    @ViewBuilder
    private func screen(_ tab: MainTab) -> some View {
        switch tab {
        case .home: HomeView()
        case .map: MyMapView()
        case .log: LogView()
        case .my: MyPageView()
        }
    }
}

#Preview {
    MainTabView()
}
