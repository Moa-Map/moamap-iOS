import SwiftUI

/// 동그란 프로필. 사진이 없으면 이름 첫 글자를, 다 못 보여 준 사람은 수를 그린다.
struct MoaMapAvatar: View {
    enum Content: Hashable {
        case cat
        case letter(String)
        case more(Int)
    }

    let content: Content
    let size: CGFloat
    var border = MoaMapPrimitiveColors.white
    @Environment(\.moaColors) private var colors

    var body: some View {
        ZStack {
            switch content {
            case .cat:
                MoaMapPrimitiveColors.white
                Image(.avatarCat)
                    .resizable()
                    .padding(size * 0.04)
            case .letter(let letter):
                // 시안의 프로필 색. 토큰에 없다.
                Color(argb: 0xFFFF_9F1C)
                text(letter, color: colors.textWhite)
            case .more(let count):
                MoaMapPrimitiveColors.white
                text("+\(count)", color: colors.textAssistive)
            }
        }
        .frame(width: size, height: size)
        .clipShape(Circle())
        .overlay { Circle().strokeBorder(border, lineWidth: max(1.5, size * 0.05)) }
        .accessibilityHidden(true)
    }

    private func text(_ text: String, color: Color) -> some View {
        Text(text)
            .font(.custom(MoaMapFontName.pretendardBold, fixedSize: size * 0.37))
            .foregroundStyle(color)
    }
}

#Preview("프로필") {
    HStack {
        MoaMapAvatar(content: .cat, size: 75)
        MoaMapAvatar(content: .letter("중"), size: 50)
        MoaMapAvatar(content: .more(2), size: 34)
    }
    .padding(20)
    .background { MoaMapPaperBackground() }
}
