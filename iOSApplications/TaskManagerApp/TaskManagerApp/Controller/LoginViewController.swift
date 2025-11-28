import UIKit
import FirebaseAuth

class LoginViewController: UIViewController {

    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!

    @IBOutlet weak var emailErrorLabel: UILabel!
    @IBOutlet weak var passwordErrorLabel: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()
        clearErrors()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        emailTextField.becomeFirstResponder()
    }

    func clearErrors() {
        emailErrorLabel.text = " "
        passwordErrorLabel.text = " "
    }

    func validateFields() -> Bool {
        clearErrors()
        var valid = true

        if trimmed(emailTextField.text).isEmpty {
            emailErrorLabel.text = "⚠️ Enter email"
            valid = false
        }

        if trimmed(passwordTextField.text).isEmpty {
            passwordErrorLabel.text = "⚠️ Enter password"
            valid = false
        }

        return valid
    }

    @IBAction func loginTapped(_ sender: UIButton) {

        guard validateFields() else { return }

        let email = emailTextField.text!
        let password = passwordTextField.text!

        Auth.auth().signIn(withEmail: email, password: password) { result, error in

            if let error = error {
                self.passwordErrorLabel.text = "⚠️ " + error.localizedDescription
                return
            }

            self.goToHome()
        }
    }

    func goToHome() {
        let sb = UIStoryboard(name: "Main", bundle: nil)
        let vc = sb.instantiateViewController(withIdentifier: "HomeViewController") as! HomeViewController

        let nav = UINavigationController(rootViewController: vc)
        nav.modalPresentationStyle = .fullScreen
        view.window?.rootViewController = nav
    }

    func trimmed(_ t: String?) -> String {
        return t?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
    }

    @IBAction func goToRegisterTapped(_ sender: Any) {
        navigationController?.popViewController(animated: true)
    }
}
