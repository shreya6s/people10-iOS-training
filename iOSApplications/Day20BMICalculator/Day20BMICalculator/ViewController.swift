import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var heightTextField: UITextField!
    @IBOutlet weak var weightTextField: UITextField!
    @IBOutlet weak var resultLabel: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()
    }

    @IBAction func calculateBMI(_ sender: UIButton) {

        // Check empty fields → show alert
        if heightTextField.text?.isEmpty == true || weightTextField.text?.isEmpty == true {
            showAlert(title: "Missing Fields", message: "Please enter both height and weight!")
            return
        }

        // Convert text to numbers
        guard let heightCM = Double(heightTextField.text!),
              let weightKG = Double(weightTextField.text!) else {
            showAlert(title: "Invalid Input", message: "Please enter valid numbers.")
            return
        }

        // Convert height to meters
        let heightM = heightCM / 100

        // Calculate BMI
        let bmi = weightKG / (heightM * heightM)

        // Show result
        resultLabel.text = String(format: "Your BMI: %.2f", bmi)
    }

    // ALERT FUNCTION
    func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
