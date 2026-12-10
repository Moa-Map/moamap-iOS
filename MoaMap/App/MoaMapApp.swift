//
//  MoaMapApp.swift
//  MoaMap
//
//  Created by jungee on 8/14/26.
//

import MapboxMaps
import SwiftUI

@main
struct MoaMapApp: App {
    @State private var container: AppContainer?

    init() {
        // 기기 언어와 상관없이 지도 라벨을 한국어로 띄운다.
        _ = SettingsServiceFactory.getInstance(storageType: .persistent)
            .set(key: MapboxCommonSettings.language, value: "ko")
        // 설정 오류가 나면 서버 주소나 키를 노출하지 않고 앱 진입을 막는다.
        do {
            _container = State(initialValue: try AppContainer(bundle: .main))
        } catch {
            _container = State(initialValue: nil)
        }
    }

    var body: some Scene {
        WindowGroup {
            #if DEBUG
            if let screen = UITestScreen(arguments: CommandLine.arguments) {
                screen.view
            } else {
                DesignPreviewRoot()
            }
            #else
            DesignPreviewRoot()
            #endif
        }
    }

    @ViewBuilder
    private var root: some View {
        Group {
            if let container {
                ContentView(container: container)
                    .onOpenURL { container.handleOpenURL($0) }
            } else {
                ContentUnavailableView(
                    "앱을 시작할 수 없습니다",
                    systemImage: "exclamationmark.triangle",
                    description: Text("앱을 업데이트한 뒤 다시 실행해 주세요.")
                )
            }
        }
    }
}
