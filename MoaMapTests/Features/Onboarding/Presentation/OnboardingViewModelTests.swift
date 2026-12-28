import Testing
import UIKit
@testable import MoaMap

@MainActor
private func viewModel(at step: OnboardingStep, companion: Companion = .friend) -> OnboardingViewModel {
    let viewModel = OnboardingViewModel()
    while viewModel.uiState.currentStep != step {
        switch viewModel.uiState.currentStep {
        case .terms: viewModel.setAgreesToAllTerms(true)
        case .placeTypes: viewModel.togglePlaceType(.cafe)
        case .preference: viewModel.selectPreference(.hidden)
        case .companion: viewModel.selectCompanion(companion)
        case .intro, .result, .createMap: break
        }
        viewModel.advance(from: viewModel.uiState.currentStep)
    }
    return viewModel
}

@MainActor
struct OnboardingViewModelTests {
    @Test
    func 첫_화면에서_시작한다() {
        let viewModel = OnboardingViewModel()
        #expect(viewModel.uiState.currentStep == .intro)
        #expect(viewModel.uiState.phase == .steps)
    }

    @Test
    func 약관과_질문_세_개와_결과를_지나_첫_지도로_간다() {
        let viewModel = viewModel(at: .createMap)
        #expect(viewModel.uiState.path == [.terms, .placeTypes, .preference, .companion, .result, .createMap])
    }

    @Test(arguments: [OnboardingStep.placeTypes, .preference, .companion])
    func 답을_고르지_않으면_다음으로_갈_수_없다(step: OnboardingStep) {
        let viewModel = viewModel(at: step)
        #expect(!viewModel.uiState.canAdvance(from: step))
        viewModel.advance(from: step)
        #expect(viewModel.uiState.currentStep == step)
    }

    @Test
    func 빠르게_두_번_눌러도_한_단계만_간다() {
        let viewModel = OnboardingViewModel()
        viewModel.advance(from: .intro)
        viewModel.advance(from: .intro)
        #expect(viewModel.uiState.path == [.terms])
    }

    @Test
    func 필수_약관만_모두_체크해도_시작할_수_있다() {
        let viewModel = viewModel(at: .terms)
        for term in OnboardingTerm.allCases where term.isRequired {
            #expect(!viewModel.uiState.canAdvance(from: .terms))
            viewModel.setAgreement(true, to: term)
        }
        #expect(!viewModel.uiState.agreesToAllTerms)
        viewModel.advance(from: .terms)
        #expect(viewModel.uiState.currentStep == .placeTypes)
    }

    @Test(arguments: [OnboardingTerm.service, .privacy, .location, .age])
    func 필수_약관을_하나라도_풀면_시작할_수_없다(term: OnboardingTerm) {
        let viewModel = viewModel(at: .terms)
        viewModel.setAgreesToAllTerms(true)
        viewModel.setAgreement(false, to: term)
        #expect(!viewModel.uiState.agreesToAllTerms)
        viewModel.advance(from: .terms)
        #expect(viewModel.uiState.currentStep == .terms)
    }

    @Test
    func 모두_동의는_선택_항목까지_체크하고_다시_누르면_모두_푼다() {
        let viewModel = viewModel(at: .terms)
        viewModel.setAgreement(true, to: .service)
        viewModel.setAgreesToAllTerms(true)
        #expect(viewModel.uiState.agreedTerms == Set(OnboardingTerm.allCases))

        viewModel.setAgreesToAllTerms(false)
        #expect(viewModel.uiState.agreedTerms.isEmpty)
    }

    @Test
    func 하나씩_모두_체크하면_모두_동의도_켜진다() {
        let viewModel = viewModel(at: .terms)
        OnboardingTerm.allCases.forEach { viewModel.setAgreement(true, to: $0) }
        #expect(viewModel.uiState.agreesToAllTerms)
    }

    @Test
    func 전문은_글이_있는_세_약관만_볼_수_있다() {
        let terms = OnboardingTerm.allCases.filter { $0.document != nil }
        #expect(terms == [.service, .privacy, .location])
        for document in terms.compactMap(\.document) {
            // 화면이 조항 제목으로 줄을 구분한다.
            #expect(Set(document.sections.map(\.title)).count == document.sections.count)
        }
    }

    @Test
    func 장소_종류는_여러_개_고르고_다시_누르면_풀린다() {
        let viewModel = viewModel(at: .placeTypes)
        viewModel.togglePlaceType(.cafe)
        viewModel.togglePlaceType(.food)
        #expect(viewModel.uiState.placeTypes == [.cafe, .food])

        viewModel.togglePlaceType(.cafe)
        viewModel.togglePlaceType(.food)
        #expect(!viewModel.uiState.canAdvance(from: .placeTypes))
    }

    @Test
    func 취향과_함께할_사람은_하나만_고른다() {
        let viewModel = OnboardingViewModel()
        viewModel.selectPreference(.mood)
        viewModel.selectPreference(.hotPlace)
        viewModel.selectCompanion(.friend)
        viewModel.selectCompanion(.lover)
        #expect(viewModel.uiState.preference == .hotPlace)
        #expect(viewModel.uiState.companion == .lover)
    }

    @Test
    func 뒤로_가도_고른_답이_남는다() {
        let viewModel = viewModel(at: .result)
        viewModel.goBack()
        viewModel.goBack()
        #expect(viewModel.uiState.currentStep == .preference)
        #expect(viewModel.uiState.placeTypes == [.cafe])
        #expect(viewModel.uiState.preference == .hidden)
        #expect(viewModel.uiState.companion == .friend)
    }

    @Test
    func 첫_화면에서_뒤로_가면_그대로다() {
        let viewModel = OnboardingViewModel()
        viewModel.goBack()
        #expect(viewModel.uiState.currentStep == .intro)
    }

    @Test
    func 시스템_뒤로_가기는_앞_단계로만_돌린다() {
        let viewModel = viewModel(at: .companion)
        viewModel.systemDidChangePath([.terms, .placeTypes])
        #expect(viewModel.uiState.currentStep == .placeTypes)

        viewModel.systemDidChangePath([.terms, .placeTypes, .result])
        #expect(viewModel.uiState.currentStep == .placeTypes)
    }

    @Test(arguments: Companion.allCases)
    func 혼자일_때만_스위치가_꺼진_채_시작한다(companion: Companion) {
        let viewModel = viewModel(at: .createMap, companion: companion)
        #expect(viewModel.uiState.invitesFriend == (companion != .alone))
    }

    @Test
    func 답을_바꾸지_않으면_직접_바꾼_스위치가_남는다() {
        let viewModel = viewModel(at: .createMap, companion: .friend)
        viewModel.setInvitesFriend(false)
        viewModel.selectCompanion(.friend)
        #expect(!viewModel.uiState.invitesFriend)

        viewModel.selectCompanion(.lover)
        #expect(viewModel.uiState.invitesFriend)
    }

    @Test
    func 처음에는_첫_장소만_담겨_있고_누르면_바뀐다() {
        let viewModel = OnboardingViewModel()
        let ids = OnboardingSample.places.map(\.id)
        #expect(viewModel.uiState.addedPlaceIDs == [ids[0]])

        viewModel.togglePlace(id: ids[0])
        viewModel.togglePlace(id: ids[1])
        #expect(viewModel.uiState.addedPlaceIDs == [ids[1]])
    }

    @Test(arguments: ["", "   ", "\n"])
    func 지도_이름이_비었거나_공백뿐이면_만들_수_없다(name: String) {
        let viewModel = viewModel(at: .createMap)
        viewModel.setMapName(name)
        #expect(!viewModel.uiState.canAdvance(from: .createMap))
        viewModel.advance(from: .createMap)
        #expect(viewModel.uiState.phase == .steps)
    }

    @Test
    func 스위치가_켜져_있으면_초대_팝업을_띄우고_닫으면_끝난다() {
        let viewModel = viewModel(at: .createMap)
        viewModel.setMapName("서촌 카페 지도")
        viewModel.advance(from: .createMap)
        #expect(viewModel.uiState.phase == .invite)

        viewModel.dismissInvite()
        #expect(viewModel.uiState.phase == .finished)
    }

    @Test
    func 스위치가_꺼져_있으면_팝업_없이_끝난다() {
        let viewModel = viewModel(at: .createMap, companion: .alone)
        viewModel.setMapName("서촌 카페 지도")
        viewModel.advance(from: .createMap)
        #expect(viewModel.uiState.phase == .finished)
    }

    @Test(arguments: [OnboardingStep.placeTypes, .preference, .companion, .result, .createMap])
    func 건너뛰면_어디서든_팝업_없이_끝난다(step: OnboardingStep) {
        let viewModel = viewModel(at: step)
        viewModel.skip()
        #expect(viewModel.uiState.phase == .finished)
    }

    @Test
    func 온보딩_이미지를_불러올_수_있다() {
        let resources: [ImageResource] = [
            .bgPaper, .catIntro, .catQuestion, .catResult, .catInvite, .paw,
            .logoGoogle, .logoKakao, .iconPeopleFill,
        ]
        for resource in resources {
            #expect(UIImage(resource: resource).size.width > 0)
        }
    }
}
