import UIKit
import CoreData

class AddPersonViewController: UIViewController, UITextFieldDelegate {

    // MARK: - Outlets
    @IBOutlet weak var nameTextField: UITextField!
    @IBOutlet weak var ageTextField: UITextField!
    @IBOutlet weak var genderSegment: UISegmentedControl!
    
    @IBOutlet weak var additionalTextField: UITextField!
    @IBOutlet weak var additionalLabel: UILabel!
    
    @IBOutlet weak var personSegment: UISegmentedControl!
    @IBOutlet weak var addButton: UIButton!
    @IBOutlet weak var closeButton: UIButton!
    
    @IBOutlet weak var nameErrorLabel: UILabel!
    @IBOutlet weak var ageErrorLabel: UILabel!
    @IBOutlet weak var extraErrorLabel: UILabel!

    
    // MARK: - Properties
    var isStudent: Bool = true
    var editingStudent: Student?
    var editingTeacher: Teacher?
    var isEditMode: Bool {
        return editingStudent != nil || editingTeacher != nil
    }


    override func viewDidLoad() {
        super.viewDidLoad()

        updateAdditionalField()
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(hideKeyboard))
        view.addGestureRecognizer(tapGesture)
        
        nameTextField.becomeFirstResponder()
        
        // CLEAR ERROR LABELS
        nameErrorLabel.text = ""
        ageErrorLabel.text = ""
        extraErrorLabel.text = ""

        
        // EDITING MODE
        
        if isEditMode {

            var person: Person?

            if let student = editingStudent {
                personSegment.selectedSegmentIndex = 0
                isStudent = true
                updateAdditionalField()

                person = student.person
                additionalTextField.text = student.rollNo
                addButton.setTitle("Update Student", for: .normal)

            } else if let teacher = editingTeacher {
                personSegment.selectedSegmentIndex = 1
                isStudent = false
                updateAdditionalField()

                person = teacher.person
                additionalTextField.text = teacher.empID
                addButton.setTitle("Update Teacher", for: .normal)
            }

            // Fill shared fields (only once)
            if let p = person {
                nameTextField.text = p.name
                ageTextField.text = "\(p.age)"
                genderSegment.selectedSegmentIndex =
                    (p.gender == "Male") ? 0 :
                    (p.gender == "Female") ? 1 : 2
            }

            personSegment.isEnabled = false
        }


    }
    
    // MARK: - Segment control change
    @IBAction func personSegmentChanged(_ sender: UISegmentedControl) {
        isStudent = (sender.selectedSegmentIndex == 0)
        updateAdditionalField()
    }

    func updateAdditionalField() {
        additionalLabel.text = isStudent ? "Roll No." : "Emp ID"
    }

    // MARK: - Add Button Action
    @IBAction func addButtonTapped(_ sender: UIButton) {

        let name = trimmed(nameTextField.text)
        let ageText = trimmed(ageTextField.text)
        let extraID = trimmed(additionalTextField.text)
        
        // Gender
        var gender = ""
        switch genderSegment.selectedSegmentIndex {
        case 0: gender = "Male"
        case 1: gender = "Female"
        default: gender = "Other"
        }


        // Clear old errors
        nameErrorLabel.text = ""
        ageErrorLabel.text = ""
        extraErrorLabel.text = ""

        // VALIDATION

        // Name
        if name.isEmpty {
            nameErrorLabel.text = "⚠️ Please enter a name."
            return
        }

        // Age
        guard let age = Int16(ageText), age > 0 else {
            ageErrorLabel.text = "⚠️ Please enter a valid age."
            return
        }


        // Roll No / Emp ID
        if extraID.isEmpty {
            extraErrorLabel.text = isStudent ? "⚠️ Please enter Roll Number." : "⚠️ Please enter Employee ID."
            return
        }

        
        // If editing - UPDATE USING CoreDataManager
        if let student = editingStudent {
            CoreDataManager.shared.updateStudent(student, name: name, age: age, gender: gender, rollNo: extraID)
            dismiss(animated: true)
            return
        }

        if let teacher = editingTeacher {
            CoreDataManager.shared.updateTeacher(teacher, name: name, age: age, gender: gender, empID: extraID)
            dismiss(animated: true)
            return
        }


        // CREATE using CoreDataManager
        if isStudent {
            CoreDataManager.shared.createStudent(name: name, age: age, gender: gender, rollNo: extraID)
        } else {
            CoreDataManager.shared.createTeacher(name: name, age: age, gender: gender, empID: extraID)
        }

        dismiss(animated: true)
    }

    @IBAction func closeButtonTapped(_ sender: Any) {
        dismiss(animated: true)
    }

    @objc func hideKeyboard() {
        view.endEditing(true)
    }

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if textField == nameTextField {
            ageTextField.becomeFirstResponder()
        } else if textField == ageTextField {
            additionalTextField.becomeFirstResponder()
        } else {
            addButtonTapped(addButton)
            textField.resignFirstResponder()
        }
        return true
    }
    
    func trimmed(_ text: String?) -> String {
        return text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
    }

}


