import UIKit
import FirebaseAuth
import CoreData

class RegisterViewController: BaseViewController {

    // MARK: - Outlets
    @IBOutlet weak var usernameTextField: UITextField!
    @IBOutlet weak var dobTextField: UITextField!
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!
    @IBOutlet weak var confirmPasswordTextField: UITextField!

    @IBOutlet weak var usernameErrorLabel: UILabel!
    @IBOutlet weak var dobErrorLabel: UILabel!
    @IBOutlet weak var emailErrorLabel: UILabel!
    @IBOutlet weak var passwordErrorLabel: UILabel!
    @IBOutlet weak var confirmPasswordErrorLabel: UILabel!

    let datePicker = UIDatePicker()

    override func viewDidLoad() {
        super.viewDidLoad()

        // Clear all error labels
        clearErrors()
        setupDOBPicker()
        
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        usernameTextField.becomeFirstResponder()
    }

    func clearErrors() {
        usernameErrorLabel.text = " "
        dobErrorLabel.text = " "
        emailErrorLabel.text = " "
        passwordErrorLabel.text = " "
        confirmPasswordErrorLabel.text = " "
    }

    // MARK: - DOB Picker
    func setupDOBPicker() {
        if #available(iOS 13.4, *) {
            datePicker.preferredDatePickerStyle = .wheels
        }
        datePicker.datePickerMode = .date
        datePicker.maximumDate = Date()

        dobTextField.inputView = datePicker
        
        let toolbar = UIToolbar()
        toolbar.sizeToFit()
        toolbar.items = [
            UIBarButtonItem.flexibleSpace(),
            UIBarButtonItem(title: "Done", style: .plain,
                            target: self, action: #selector(donePressed))
        ]
        dobTextField.inputAccessoryView = toolbar
    }


    @objc func donePressed() {
        let df = DateFormatter()
        df.dateFormat = "dd/MM/yyyy"
        dobTextField.text = df.string(from: datePicker.date)
        dobTextField.resignFirstResponder()
    }

    // MARK: - Validation
    func validateFields() -> Bool {

        clearErrors()
        var valid = true

        if trimmed(usernameTextField.text).isEmpty {
            usernameErrorLabel.text = "⚠️ Enter username"
            valid = false
        }

        if trimmed(dobTextField.text).isEmpty {
            dobErrorLabel.text = "⚠️ Select DOB"
            valid = false
        }

        if let email = emailTextField.text, !isValidEmail(email) {
            emailErrorLabel.text = "⚠️ Enter valid email"
            valid = false
        }

        if let pwd = passwordTextField.text, pwd.count < 6 {
            passwordErrorLabel.text = "⚠️ Password must be ≥ 6 characters"
            valid = false
        }

        if passwordTextField.text != confirmPasswordTextField.text {
            confirmPasswordErrorLabel.text = "⚠️ Passwords do not match"
            valid = false
        }

        return valid
    }

    func isValidEmail(_ email: String) -> Bool {
        let re = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        return NSPredicate(format: "SELF MATCHES %@", re).evaluate(with: email)
    }

    // MARK: - Sign Up
    @IBAction func signUpTapped(_ sender: UIButton) {

        guard validateFields() else { return }

        let email = emailTextField.text!
        let password = passwordTextField.text!

        Auth.auth().createUser(withEmail: email, password: password) { result, error in

            if let error = error {
                let mapped = mapFirebaseError(error)
                self.showAlert(mapped.rawValue)
                return
            }

            guard let uid = result?.user.uid else { return }

            self.saveUser(uid: uid)

            KeychainHelper.shared.save("email", value: email)
            KeychainHelper.shared.save("password", value: password)
            UserDefaults.standard.set(true, forKey: "isLoggedIn")

            self.goToHome()

        }
    }
    
    @IBAction func loginTapped(_ sender: Any) {
        let sb = UIStoryboard(name: "Main", bundle: nil)
        let loginVC = sb.instantiateViewController(withIdentifier: "LoginViewController") as! LoginViewController
        
        if var stack = navigationController?.viewControllers {
               stack.removeLast()               // remove Login
               stack.append(loginVC)         // add Register
               navigationController?.setViewControllers(stack, animated: true)
           }
    }

    func saveUser(uid: String) {
        let context = (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext
        let newUser = User(context: context)

        newUser.id = uid
        newUser.username = trimmed(usernameTextField.text)
        newUser.email = trimmed(emailTextField.text)
        newUser.dob = datePicker.date
        newUser.createdAt = Date()

        try? context.save()
    }
    
    override func onLastTextFieldReturn() {
        signUpTapped(UIButton())
    }

    func trimmed(_ t: String?) -> String {
        return t?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
    }
    
    func showAlert(_ message: String) {
        let alert = UIAlertController(title: "Error", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

}
