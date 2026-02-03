import UIKit
import FirebaseAuth

class LoginViewController: BaseViewController {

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
                let mapped = mapFirebaseError(error)
                self.showAlert(mapped.rawValue)
                return
            }

            KeychainHelper.shared.save("email", value: email)
            KeychainHelper.shared.save("password", value: password)
            UserDefaults.standard.set(true, forKey: "isLoggedIn")

            self.goToHome()

        }
    }
    
    @IBAction func signUpTapped(_ sender: Any) {
        let sb = UIStoryboard(name: "Main", bundle: nil)
        let registerVC = sb.instantiateViewController(withIdentifier: "RegisterViewController") as! RegisterViewController
        
        if var stack = navigationController?.viewControllers {
               stack.removeLast()               // remove Login
               stack.append(registerVC)         // add Register
               navigationController?.setViewControllers(stack, animated: true)
           }
    }
    
    override func onLastTextFieldReturn() {
        loginTapped(UIButton())
    }


    func trimmed(_ t: String?) -> String {
        return t?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
    }

    @IBAction func goToRegisterTapped(_ sender: Any) {
        navigationController?.popViewController(animated: true)
    }
    
    func showAlert(_ message: String) {
        let alert = UIAlertController(title: "Error", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

}
