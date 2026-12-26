import SwiftUI

/// 새 앱의 뼈대. 탭 내용이 만들어지면 `ComingSoonView` 자리를 바꾼다.
struct MainTabView: View {
    @State private var selection = MainTab.home

    var body: some View {
        // 탭을 오가도 각 화면의 상태가 남도록 시스템 TabView 를 쓰고 바만 새로 그린다.
        TabView(selection: $selection) {
            ForEach(MainTab.allCases) { tab in
                ComingSoonView(title: tab.title)
                    .toolbar(.hidden, for: .tabBar)
                    .tag(tab)
            }
        }
        .overlay(alignment: .bottom) {
            // 시안은 홈 인디케이터와 상관없이 화면 맨 아래에서 20 띄운다.
            MoaMapV3BottomBar(selection: $selection)
                .padding(.horizontal, 20)
                .padding(.bottom, 20)
                .ignoresSafeArea(edges: .bottom)
        }
    }
}

private struct ComingSoonView: View {
    let title: String
    @Environment(\.moaV3Colors) private var colors
    @Environment(\.moaV3Typography) private var typography

    var body: some View {
        VStack(spacing: 8) {
            Text(title)
                .moaTextStyle(typography.title2)
                .foregroundStyle(colors.textNormal)
            Text("준비 중이에요")
                .moaTextStyle(typography.body2)
                .foregroundStyle(colors.textAssistive)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background { colors.backgroundPrimary.ignoresSafeArea() }
    }
}

#Preview {
    MainTabView()
}
