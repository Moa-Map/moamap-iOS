import SwiftUI

/// 내비게이션 바를 숨기면 꺼지는 "밀어서 뒤로 가기"를 다시 켠다. 쌓이는 화면의 배경에 붙인다.
struct SwipeBackEnabler: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> Controller { Controller() }
    func updateUIViewController(_ controller: Controller, context: Context) {}

    final class Controller: UIViewController, UIGestureRecognizerDelegate {
        override func viewDidAppear(_ animated: Bool) {
            super.viewDidAppear(animated)
            navigationController?.interactivePopGestureRecognizer?.delegate = self
            // iOS 26 부터는 가장자리에서 밀어도 이 제스처가 받는다.
            if #available(iOS 26.0, *) {
                navigationController?.interactiveContentPopGestureRecognizer?.delegate = self
            }
        }

        func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
            (navigationController?.viewControllers.count ?? 0) > 1
        }
    }
}
