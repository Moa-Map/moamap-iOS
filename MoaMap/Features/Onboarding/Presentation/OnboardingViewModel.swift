import Foundation
import Observation

nonisolated enum OnboardingStep: CaseIterable, Hashable, Sendable {
    case intro, terms, placeTypes, preference, companion, result, createMap

    static let questions: [OnboardingStep] = [.placeTypes, .preference, .companion]

    fileprivate var next: OnboardingStep? {
        let steps = Self.allCases
        guard let index = steps.firstIndex(of: self), index + 1 < steps.count else { return nil }
        return steps[index + 1]
    }
}

nonisolated enum OnboardingPhase: Equatable, Sendable {
    case steps
    /// 지도를 만든 뒤 홈 위에 친구 초대 팝업이 떠 있다.
    case invite
    case finished
}

nonisolated struct OnboardingUiState: Equatable, Sendable {
    fileprivate(set) var phase = OnboardingPhase.steps
    /// 첫 화면 위에 쌓인 단계.
    fileprivate(set) var path: [OnboardingStep] = []
    fileprivate(set) var agreedTerms: Set<OnboardingTerm> = []
    fileprivate(set) var placeTypes: Set<PlaceType> = []
    fileprivate(set) var preference: PlacePreference?
    fileprivate(set) var companion: Companion?
    fileprivate(set) var mapName = ""
    fileprivate(set) var addedPlaceIDs = Set(OnboardingSample.places.prefix(1).map(\.id))
    fileprivate(set) var invitesFriend = true

    var currentStep: OnboardingStep { path.last ?? .intro }
    var agreesToAllTerms: Bool { agreedTerms.count == OnboardingTerm.allCases.count }

    func canAdvance(from step: OnboardingStep) -> Bool {
        switch step {
        case .intro, .result: true
        case .terms: agreedTerms.isSuperset(of: OnboardingTerm.required)
        case .placeTypes: !placeTypes.isEmpty
        case .preference: preference != nil
        case .companion: companion != nil
        case .createMap: !mapName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        }
    }
}

@MainActor @Observable
final class OnboardingViewModel {
    private(set) var uiState = OnboardingUiState()

    /// 화면이 넘어가는 동안 앞 화면의 버튼이 또 눌려도 한 번만 넘어가도록 누른 화면을 받는다.
    func advance(from step: OnboardingStep) {
        guard uiState.phase == .steps, step == uiState.currentStep, uiState.canAdvance(from: step) else { return }
        if let next = step.next {
            uiState.path.append(next)
        } else {
            uiState.phase = uiState.invitesFriend ? .invite : .finished
        }
    }

    func goBack() {
        _ = uiState.path.popLast()
    }

    /// 밀어서 뒤로 가기처럼 시스템이 바꾼 경로를 받는다.
    func systemDidChangePath(_ path: [OnboardingStep]) {
        guard path.count < uiState.path.count, uiState.path.starts(with: path) else { return }
        uiState.path = path
    }

    func skip() {
        uiState.phase = .finished
    }

    func dismissInvite() {
        uiState.phase = .finished
    }

    func setAgreement(_ agrees: Bool, to term: OnboardingTerm) {
        if agrees {
            uiState.agreedTerms.insert(term)
        } else {
            uiState.agreedTerms.remove(term)
        }
    }

    /// 선택 항목까지 한꺼번에 바꾼다.
    func setAgreesToAllTerms(_ agrees: Bool) {
        uiState.agreedTerms = agrees ? Set(OnboardingTerm.allCases) : []
    }

    func togglePlaceType(_ type: PlaceType) {
        uiState.placeTypes.formSymmetricDifference([type])
    }

    func selectPreference(_ preference: PlacePreference) {
        uiState.preference = preference
    }

    func selectCompanion(_ companion: Companion) {
        guard companion != uiState.companion else { return }
        uiState.companion = companion
        uiState.invitesFriend = companion != .alone
    }

    func setMapName(_ name: String) {
        uiState.mapName = name
    }

    func togglePlace(id: RecommendedPlace.ID) {
        uiState.addedPlaceIDs.formSymmetricDifference([id])
    }

    func setInvitesFriend(_ invites: Bool) {
        uiState.invitesFriend = invites
    }
}
