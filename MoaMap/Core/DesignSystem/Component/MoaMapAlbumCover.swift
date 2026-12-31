import SwiftUI

/// 앞 주머니를 그리는 방법. 디자이너가 비교하는 로그 시안 네 개의 차이는 이것뿐이다.
nonisolated enum AlbumPocketStyle: Int, CaseIterable, Identifiable {
    case translucent = 1, fill, fillAndBackground, background

    var id: Self { self }

    /// Figma 화면 이름 끝에 붙은 말 그대로.
    var name: String {
        switch self {
        case .translucent: "반투명"
        case .fill: "fill"
        case .fillAndBackground: "fill+background"
        case .background: "background"
        }
    }

    var opacity: Double { self == .translucent ? 0.5 : 0.9 }
    var hasInnerShadow: Bool { self != .background }
    var hasOuterShadow: Bool { self == .fillAndBackground || self == .background }
}

/// 앨범 색. 시안 전용이라 토큰에 없다.
enum AlbumTint {
    case pink, orange, mint, purple

    var fill: Color {
        switch self {
        case .pink: Color(argb: 0xFFFF_DAD7)
        case .orange: Color(argb: 0xFFFF_E3CA)
        case .mint: Color(argb: 0xFFD5_F6F5)
        case .purple: Color(argb: 0xFFED_DEFA)
        }
    }

    var innerShadow: Color {
        switch self {
        case .pink: Color(argb: 0xFFDF_B8B5)
        case .orange: Color(argb: 0xFFDF_C5AE)
        case .mint: Color(argb: 0xFFA8_C1C0)
        case .purple: Color(argb: 0xFFC9_BBD6)
        }
    }
}

/// 사진 몇 장이 주머니에 꽂힌 앨범 표지. 좌표는 시안(폭 151.25) 그대로다.
struct MoaMapAlbumCover: View {
    /// 사진 위치는 뒤판의 위쪽 끝을 0 으로 잰 것이라, 위로 삐져나오면 음수다.
    let photos: [(image: ImageResource, frame: CGRect)]
    let tint: AlbumTint
    let style: AlbumPocketStyle
    /// 뒤판 위로 비워 둘 높이. 한 줄에 놓인 앨범은 같은 값을 써서 아래를 맞춘다.
    let overhang: CGFloat

    private static var width: CGFloat { 151.25 }
    private static var backHeight: CGFloat { 120 }
    private static var pocketHeight: CGFloat { 108.75 }
    /// 시안의 흐림 25 는 표준편차 12.5 다.
    private static var backdropBlur: CGFloat { 12.5 }
    private static var backdropMargin: CGFloat { 40 }

    private var height: CGFloat { overhang + Self.backHeight }

    var body: some View {
        ScaledCanvas(width: Self.width, height: height) {
            contents
            if style.hasOuterShadow {
                outerShadow.offset(y: pocketTop)
            }
            // 주머니 뒤를 흐리게 비추려고 같은 그림을 한 번 더 그려 흐린 뒤 주머니 모양으로 오린다.
            contents
                .padding(Self.backdropMargin)
                .background(MoaMapPaperBackground.base)
                .blur(radius: Self.backdropBlur)
                .padding(-Self.backdropMargin)
                .mask(alignment: .topLeading) { sized(pocket).offset(y: pocketTop) }
            sized(pocket.fill(tint.fill.opacity(style.opacity))).offset(y: pocketTop)
            if style.hasInnerShadow {
                innerShadow.offset(y: pocketTop)
            }
        }
        .accessibilityHidden(true)
    }

    private var pocketTop: CGFloat { height - Self.pocketHeight }
    private var pocket: AlbumPocketShape { AlbumPocketShape(hasWideNotch: style == .background) }

    private func sized(_ view: some View) -> some View {
        view.frame(width: Self.width, height: Self.pocketHeight)
    }

    private var contents: some View {
        ZStack(alignment: .topLeading) {
            RoundedRectangle(cornerRadius: 10, style: .circular)
                .fill(tint.fill)
                .frame(width: 138.75, height: Self.backHeight)
                .offset(x: 6.25, y: overhang)
            ForEach(Array(photos.enumerated()), id: \.offset) { _, photo in
                Image(photo.image)
                    .resizable()
                    .frame(width: photo.frame.width, height: photo.frame.height)
                    .offset(x: photo.frame.minX, y: overhang + photo.frame.minY)
            }
        }
        .frame(width: Self.width, height: height, alignment: .topLeading)
    }

    /// 주머니가 비쳐 보이므로 그림자를 바깥에만 남긴다.
    private var outerShadow: some View {
        sized(pocket.fill(.black))
            .shadow(color: .black.opacity(0.25), radius: 2, y: -2)
            .overlay { pocket.blendMode(.destinationOut) }
            .compositingGroup()
    }

    /// `ShadowStyle.inner` 는 반투명한 칠에 맞춰 함께 옅어져서, 바깥쪽을 흐리게 칠한 뒤 안쪽만 남긴다.
    private var innerShadow: some View {
        sized(
            InvertedShape(shape: pocket)
                .fill(tint.innerShadow, style: FillStyle(eoFill: true))
                .offset(y: 1.25)
                .blur(radius: innerShadowBlur)
        )
        .mask { pocket }
    }

    private var innerShadowBlur: CGFloat {
        if style == .translucent { return 20 }
        return tint == .pink ? 2.5 : 5
    }
}

/// 왼쪽 위에 손잡이가 튀어나온 폴더 앞판. 시안 SVG 의 좌표(151×109)를 옮겼다.
private nonisolated struct AlbumPocketShape: Shape {
    /// 4번 시안만 손잡이에서 내려오는 곡선이 더 완만하다.
    let hasWideNotch: Bool

    func path(in rect: CGRect) -> Path {
        var path = Path()
        func point(_ x: CGFloat, _ y: CGFloat) -> CGPoint { CGPoint(x: x, y: y) }
        path.move(to: point(0.011, 10.483))
        path.addCurve(to: point(10.024, 0), control1: point(-0.251, 4.773), control2: point(4.307, 0))
        if hasWideNotch {
            path.addLine(to: point(52.84, 0))
            path.addCurve(to: point(58.935, 2.81), control1: point(55.185, 0), control2: point(57.412, 1.026))
        } else {
            path.addLine(to: point(54.227, 0))
            path.addCurve(to: point(58.035, 1.754), control1: point(55.692, 0), control2: point(57.083, 0.641))
        }
        path.addLine(to: point(65.058, 9.966))
        path.addCurve(to: point(68.866, 11.72), control1: point(66.01, 11.079), control2: point(67.401, 11.72))
        path.addLine(to: point(140.574, 11.72))
        path.addCurve(to: point(150.584, 22.259), control1: point(146.312, 11.72), control2: point(150.879, 16.529))
        path.addLine(to: point(146.605, 99.493))
        path.addCurve(to: point(136.595, 109), control1: point(146.331, 104.821), control2: point(141.931, 109))
        path.addLine(to: point(14.113, 109))
        path.addCurve(to: point(4.101, 99.437), control1: point(8.757, 109), control2: point(4.347, 104.788))
        path.closeSubpath()
        return path.applying(CGAffineTransform(scaleX: rect.width / 151.25, y: rect.height / 109))
    }
}

/// 주머니 바깥쪽 전체. 안쪽 그림자를 만들 때 쓴다.
private nonisolated struct InvertedShape<S: Shape>: Shape {
    let shape: S

    func path(in rect: CGRect) -> Path {
        var path = Path(rect.insetBy(dx: -80, dy: -80))
        path.addPath(shape.path(in: rect))
        return path
    }
}
