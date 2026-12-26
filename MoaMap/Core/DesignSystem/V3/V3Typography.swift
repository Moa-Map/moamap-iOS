import SwiftUI

/// 리디자인(V3) 글자 스타일 20종. 값은 design-system 저장소 v3.0.0 `tokens/semantic/typography.json`.
/// 전부 Pretendard 다. v1 `MoaMapTypography` 와 이름이 같아도 값이 다르다(예: `body1` 은 15 Medium).
/// 적용은 v1 과 같은 `.moaTextStyle(_:)` 를 쓴다.
nonisolated struct MoaMapV3Typography: Sendable {
    let display1: MoaMapTextStyle
    let display2: MoaMapTextStyle
    let title1: MoaMapTextStyle
    let title2: MoaMapTextStyle
    let title3: MoaMapTextStyle
    let subtitle1: MoaMapTextStyle
    let subtitle2: MoaMapTextStyle
    let subtitle3: MoaMapTextStyle
    let body1: MoaMapTextStyle
    let body2: MoaMapTextStyle
    let body3: MoaMapTextStyle
    let body4: MoaMapTextStyle
    let button0: MoaMapTextStyle
    let button1: MoaMapTextStyle
    let button2: MoaMapTextStyle
    let button3: MoaMapTextStyle
    let button4: MoaMapTextStyle
    let caption0: MoaMapTextStyle
    let caption1: MoaMapTextStyle
    let caption2: MoaMapTextStyle
}

/// 자간은 토큰의 px 값을 그대로 쓴다(대부분 글자 크기의 -2%).
private nonisolated func pretendard(
    _ size: CGFloat,
    _ fontName: String,
    _ lineHeightRatio: CGFloat,
    _ letterSpacing: CGFloat
) -> MoaMapTextStyle {
    MoaMapTextStyle(
        fontName: fontName,
        size: size,
        lineHeight: size * lineHeightRatio,
        letterSpacing: letterSpacing
    )
}

nonisolated extension MoaMapV3Typography {
    static let tokens = MoaMapV3Typography(
        display1: pretendard(32, MoaMapFontName.pretendardBold, 1.3, -0.64),
        display2: pretendard(28, MoaMapFontName.pretendardBold, 1.3, -0.56),
        title1: pretendard(24, MoaMapFontName.pretendardBold, 1.3, -0.48),
        title2: pretendard(20, MoaMapFontName.pretendardBold, 1.3, -0.40),
        title3: pretendard(18, MoaMapFontName.pretendardBold, 1.3, -0.36),
        subtitle1: pretendard(16, MoaMapFontName.pretendardBold, 1.3, -0.32),
        subtitle2: pretendard(16, MoaMapFontName.pretendardSemiBold, 1.3, -0.32),
        subtitle3: pretendard(15, MoaMapFontName.pretendardSemiBold, 1.3, -0.30),
        body1: pretendard(15, MoaMapFontName.pretendardMedium, 1.5, -0.30),
        body2: pretendard(15, MoaMapFontName.pretendardRegular, 1.5, -0.30),
        body3: pretendard(14, MoaMapFontName.pretendardMedium, 1.5, -0.28),
        body4: pretendard(14, MoaMapFontName.pretendardRegular, 1.5, -0.28),
        button0: pretendard(16, MoaMapFontName.pretendardSemiBold, 1.4, -0.32),
        button1: pretendard(16, MoaMapFontName.pretendardRegular, 1.4, -0.32),
        button2: pretendard(14, MoaMapFontName.pretendardSemiBold, 1.3, 0),
        button3: pretendard(14, MoaMapFontName.pretendardRegular, 1.3, -0.28),
        button4: pretendard(12, MoaMapFontName.pretendardRegular, 1.4, -0.24),
        caption0: pretendard(12, MoaMapFontName.pretendardMedium, 1.3, -0.24),
        caption1: pretendard(12, MoaMapFontName.pretendardRegular, 1.3, -0.24),
        caption2: pretendard(11, MoaMapFontName.pretendardRegular, 1.3, -0.22)
    )
}
