import SwiftUI

nonisolated extension Color {
    init(argb: UInt32) {
        self.init(
            .sRGB,
            red: Double((argb >> 16) & 0xFF) / 255,
            green: Double((argb >> 8) & 0xFF) / 255,
            blue: Double(argb & 0xFF) / 255,
            opacity: Double((argb >> 24) & 0xFF) / 255
        )
    }
}

/// 팔레트 원색. 값은 design-system 저장소 v3.0.0 `tokens/primitive/color.json`.
/// 화면에서 직접 쓰지 않고 `MoaMapColors` 를 거친다.
nonisolated enum MoaMapPrimitiveColors {
    static let black = Color(argb: 0xFF00_0000)
    static let white = Color(argb: 0xFFFF_FFFF)
    static let white40 = Color(argb: 0x66FF_FFFF)

    // 무채색 램프. 토큰 이름이 primary 라 그대로 따른다(파랑 아님).
    static let primary950 = Color(argb: 0xFF0C_0D0D)
    static let primary900 = Color(argb: 0xFF18_1A1B)
    static let primary850 = Color(argb: 0xFF24_2628)
    static let primary800 = Color(argb: 0xFF30_3336)
    static let primary750 = Color(argb: 0xFF3D_4043)
    static let primary700 = Color(argb: 0xFF49_4D50)
    static let primary650 = Color(argb: 0xFF55_595E)
    static let primary550 = Color(argb: 0xFF6D_7378)
    static let primary450 = Color(argb: 0xFF87_8C92)
    static let primary350 = Color(argb: 0xFFA1_A6AA)
    static let primary250 = Color(argb: 0xFFBC_BFC2)
    static let primary150 = Color(argb: 0xFFD7_D9DB)
    static let primary100 = Color(argb: 0xFFE4_E5E7)
    static let primary50 = Color(argb: 0xFFF2_F2F3)

    static let coralPink = Color(argb: 0xFFFF_DAD7)
    static let iceBlue = Color(argb: 0xFFD5_F6F5)
    static let lemon = Color(argb: 0xFFFF_F5C4)
    static let mistBlue = Color(argb: 0xFFDC_EBFF)
    static let lavender = Color(argb: 0xFFED_DEFA)
    static let peach = Color(argb: 0xFFFF_E3CA)
    static let lime = Color(argb: 0xFFEF_F7BE)
    static let mint = Color(argb: 0xFFD6_F3DF)

    static let backgroundPrimary = Color(argb: 0xFFF7_F7F7)
    static let backgroundSecondary = Color(argb: 0xFFEB_EDF0)
    /// 검정 20%.
    static let backgroundDim = Color(argb: 0x3300_0000)

    static let statusError = Color(argb: 0xFFF3_3326)
    static let statusCaution = Color(argb: 0xFFFA_9538)
    static let statusSuccess = Color(argb: 0xFF3D_C061)
}

/// 의미 색. 값은 design-system 저장소 v3.0.0 `tokens/semantic/color.json`.
nonisolated struct MoaMapColors: Sendable {
    let textNormal: Color
    let textAlternative: Color
    let textAssistive: Color
    let textDisable: Color
    let textWhite: Color
    let backgroundPrimary: Color
    let backgroundSecondary: Color
    let backgroundDim: Color
    /// 떠 있는 바처럼 뒤가 비쳐 보이는 배경.
    let backgroundFloating: Color
    let statusError: Color
    let statusCaution: Color
    let statusSuccess: Color
    let lineNormal: Color
    let lineAlternative: Color
}

nonisolated extension MoaMapColors {
    /// 다크 테마는 없다.
    static let light = MoaMapColors(
        textNormal: MoaMapPrimitiveColors.primary950,
        textAlternative: MoaMapPrimitiveColors.primary750,
        textAssistive: MoaMapPrimitiveColors.primary550,
        textDisable: MoaMapPrimitiveColors.primary250,
        textWhite: MoaMapPrimitiveColors.white,
        backgroundPrimary: MoaMapPrimitiveColors.backgroundPrimary,
        backgroundSecondary: MoaMapPrimitiveColors.backgroundSecondary,
        backgroundDim: MoaMapPrimitiveColors.backgroundDim,
        backgroundFloating: MoaMapPrimitiveColors.white40,
        statusError: MoaMapPrimitiveColors.statusError,
        statusCaution: MoaMapPrimitiveColors.statusCaution,
        statusSuccess: MoaMapPrimitiveColors.statusSuccess,
        lineNormal: MoaMapPrimitiveColors.primary50,
        lineAlternative: MoaMapPrimitiveColors.primary100
    )
}

extension EnvironmentValues {
    @Entry var moaColors: MoaMapColors = .light
}
