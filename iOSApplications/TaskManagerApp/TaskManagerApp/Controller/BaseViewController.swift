import UIKit

class BaseViewController: UIViewController, UITextFieldDelegate {

    override func viewDidLoad() {
        super.viewDidLoad()
        setupKeyboardDismiss()
    }
    
    func goToHome() {
        let sb = UIStoryboard(name: "Main", bundle: nil)
        let tabBarController = sb.instantiateViewController(withIdentifier: "MainTabBarController") as! UITabBarController

        tabBarController.modalPresentationStyle = .fullScreen
        view.window?.rootViewController = tabBarController
    }


    // MARK: - Dismiss keyboard on tap outside
    private func setupKeyboardDismiss() {
        let tap = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)
    }

    @objc func dismissKeyboard() {
        view.endEditing(true)
    }

    // MARK: - Return Key Navigation
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        let nextTag = textField.tag + 1

        if let nextResponder = view.viewWithTag(nextTag) as? UITextField {
            nextResponder.becomeFirstResponder()
        } else {
            onLastTextFieldReturn()
            textField.resignFirstResponder()
        }
        return true
    }

    // MARK: - Override in subclasses
    func onLastTextFieldReturn() {
        // Child classes override this
    }
}
