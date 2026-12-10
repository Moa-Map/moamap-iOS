import SwiftUI

/// 화면 상단 큰 제목. Figma: 상태바(44) 아래 60 높이 영역 세로 가운데, 좌 20.
/// accessory 는 제목과 같은 세로 가운데의 오른쪽 20 에 놓인다.
struct PreviewScreenTitle<Accessory: View>: View {
    let text: String
    @ViewBuilder let accessory: () -> Accessory

    var body: some View {
        HStack(spacing: 0) {
            Text(text)
                .moaTextStyle(PreviewType.title1)
                .foregroundStyle(PreviewColor.textNormal)
            Spacer(minLength: 0)
            accessory()
        }
        .padding(.horizontal, 20)
        .frame(height: 60)
        .padding(.top, 6)
    }
}

enum PreviewNavTab: CaseIterable, Identifiable {
    case home, map, log, profile

    var id: Self { self }

    var icon: String {
        switch self {
        case .home: "ic_nav_home"
        case .map: "ic_nav_map"
        case .log: "ic_nav_pencil"
        case .profile: "ic_nav_profile"
        }
    }

    var accessibilityName: String {
        switch self {
        case .home: "Home"
        case .map: "Map"
        case .log: "Log"
        case .profile: "Profile"
        }
    }
}

/// Figma `Navigation`: 4 패딩, 반투명 흰색(#FFFFFF66) + backdrop blur 10.
/// backdrop 은 내비게이션 뒤에 있는 화면을 이 크기로 잘라 둔 것이다.
struct PreviewNavigationBar<Backdrop: View>: View {
    let selected: PreviewNavTab
    let onSelect: (PreviewNavTab) -> Void
    @ViewBuilder let backdrop: () -> Backdrop

    var body: some View {
        HStack(spacing: 0) {
            ForEach(PreviewNavTab.allCases) { tab in
                NavItem(tab: tab, isSelected: tab == selected) { onSelect(tab) }
            }
        }
        .padding(4)
        .background {
            ZStack {
                backdrop()
                Color.white.opacity(0x66 / 255)
            }
            .clipShape(Capsule())
        }
        .overlay {
            Capsule().strokeBorder(Color(previewHex: 0x171817, opacity: 0x0A / 255), lineWidth: 1)
        }
        .background {
            Capsule()
                .fill(PreviewColor.paperBase)
                .figmaShadow(Color(previewHex: 0x232D37, opacity: 0x24 / 255), blur: 30, y: 10)
        }
    }
}

private struct NavItem: View {
    let tab: PreviewNavTab
    let isSelected: Bool
    let onTap: () -> Void

    var body: some View {
        Image(tab.icon)
            .renderingMode(.template)
            .resizable()
            .frame(width: 24, height: 24)
            .foregroundStyle(isSelected ? PreviewColor.white : PreviewColor.grey950)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 12)
            .background(isSelected ? PreviewColor.grey950 : Color.clear, in: Capsule())
            .contentShape(Capsule())
            .onTapGesture(perform: onTap)
            .accessibilityElement()
            .accessibilityLabel(tab.accessibilityName)
            .accessibilityAddTraits(isSelected ? [.isButton, .isSelected] : .isButton)
    }
}

enum PreviewPlusStyle { case light, dark }

/// 지도 카드의 참여자 아바타 묶음. Figma 의 겹침 간격을 지름 size 기준 비율로 옮겼다.
/// 순서: 빈 흰 원 → '준' 주황 원 → 고양이 프로필 → +N
struct PreviewAvatarGroup: View {
    let size: CGFloat
    let plusStyle: PreviewPlusStyle

    var body: some View {
        let border = size * 0.0527
        let dark = plusStyle == .dark
        ZStack(alignment: .topLeading) {
            Circle()
                .fill(PreviewColor.white)
                .frame(width: size, height: size)

            Circle()
                .fill(PreviewColor.avatarOrange)
                .overlay {
                    Text("준")
                        .font(.custom(PreviewFont.bold, size: size * 0.3684))
                        .tracking(size * 0.3684 * -0.03)
                        .foregroundStyle(PreviewColor.white)
                }
                .overlay { Circle().strokeBorder(PreviewColor.white, lineWidth: border) }
                .frame(width: size, height: size)
                .offset(x: size * 0.737)

            ZStack(alignment: .topLeading) {
                PreviewColor.white
                Image("img_avatar_cat")
                    .resizable()
                    .scaledToFill()
                    .frame(width: size * 0.921, height: size * 0.921)
                    .clipped()
                    .offset(x: -size * 0.0263, y: -size * 0.0263)
            }
            .frame(width: size, height: size)
            .clipShape(Circle())
            .overlay { Circle().strokeBorder(PreviewColor.white, lineWidth: border) }
            .offset(x: size * 1.4736)

            Circle()
                .fill(dark ? PreviewColor.black : PreviewColor.white)
                .overlay {
                    Text("+2")
                        .moaTextStyle(PreviewType.pretendard(size * 0.3976, bold: true))
                        .foregroundStyle(dark ? PreviewColor.white : PreviewColor.textAssistive)
                }
                .overlay { Circle().strokeBorder(dark ? PreviewColor.black : PreviewColor.white, lineWidth: border) }
                .frame(width: size, height: size)
                .offset(x: size * 2.098)
        }
        .frame(width: size * 3.098, height: size, alignment: .topLeading)
    }
}

/// 질감 조절 패널을 여는 작은 버튼. 디자인 요소가 아니라 확인용 도구.
struct TextureLabButton: View {
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            Text("질감")
                .moaTextStyle(PreviewType.pretendard(13, bold: false))
                .foregroundStyle(PreviewColor.textAssistive)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(Color.black.opacity(0x14 / 255), in: Capsule())
        }
        .buttonStyle(.plain)
    }
}
