import Testing
@testable import MoaMap

/// 상대 플랫폼과 같은 문구여야 한다.
@Test
func 접근성_이름은_약속한_문구와_같다() {
    #expect(A11yLabel.back == "뒤로가기")
    #expect(A11yLabel.clearText == "입력 지우기")
    #expect(A11yLabel.loginGoogle == "구글로 로그인")
    #expect(A11yLabel.loginKakao == "카카오로 로그인")
    #expect(A11yLabel.mapNameInput == "지도 이름")
    #expect(A11yLabel.addPlace(placeName: "을지로 한약방 커피") == "을지로 한약방 커피 담기")
    #expect(A11yLabel.removePlace(placeName: "을지로 한약방 커피") == "을지로 한약방 커피 담기 취소")
    #expect(A11yLabel.inviteToggle == "친구랑 같이 쓰기")
    #expect(A11yLabel.copyInviteLink == "초대 링크 복사")
    #expect(A11yLabel.notifications == "알림")
    #expect(A11yLabel.settings == "설정")
    #expect(A11yLabel.listView == "목록 보기")
    #expect(A11yLabel.calendarView == "달력 보기")
    #expect(A11yLabel.viewCollection(title: "겨울 데이트") == "겨울 데이트 보기")
    #expect(A11yLabel.memberCount(5) == "5명 함께")
    #expect(A11yLabel.monthlyPlaces(month: 10, count: 9) == "10월 9곳")
    #expect(A11yLabel.viewTerm(title: "서비스 이용약관") == "서비스 이용약관 보기")
    #expect(A11yLabel.onboardingStep(current: 2, total: 3) == "3단계 중 2단계")
}
