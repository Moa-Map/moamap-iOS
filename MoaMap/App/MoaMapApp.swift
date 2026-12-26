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
    init() {
        // 기기 언어와 상관없이 지도 라벨을 한국어로 띄운다.
        _ = SettingsServiceFactory.getInstance(storageType: .persistent)
            .set(key: MapboxCommonSettings.language, value: "ko")
    }

    var body: some Scene {
        WindowGroup {
            MainTabView()
        }
    }
}
