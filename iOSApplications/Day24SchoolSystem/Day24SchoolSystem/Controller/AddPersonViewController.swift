//
//  AddPersonViewController.swift
//  Day24SchoolSystem
//
//  Created by Shreya Sunil on 18/11/25.
//

import UIKit
import CoreData

class AddPersonViewController: UIViewController, UITextFieldDelegate {


    // MARK: - Outlets
    @IBOutlet weak var nameTextField: UITextField!
    @IBOutlet weak var ageTextField: UITextField!
    @IBOutlet weak var genderSegment: UISegmentedControl!
    @IBOutlet weak var additionalTextField: UITextField! //RollNo or EmpID
    @IBOutlet weak var additionalLabel: UILabel!
    @IBOutlet weak var addButton: UIButton!
    @IBOutlet weak var headingLabel: UILabel!
    @IBOutlet weak var closeButton: UIButton!
    
    
    // MARK: - Properties
    var isStudent: Bool = true

    override func viewDidLoad() {
        super.viewDidLoad()
        
        if isStudent {
            additionalLabel.text = "Roll No"
            headingLabel.text = "Enter Details of Student"
            addButton.setTitle("Add Student", for: .normal)
        } else {
            additionalLabel.text = "Employee ID"
            headingLabel.text = "Enter Details of Employee"
            addButton.setTitle("Add Employee", for: .normal)
        }
        
        nameTextField.becomeFirstResponder()
        
        nameTextField.delegate = self
        ageTextField.delegate = self
        additionalTextField.delegate = self
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(hideKeyboard))
        view.addGestureRecognizer(tapGesture)


    }


    @IBAction func addButtonTapped(_ sender: UIButton) {
        let name = nameTextField.text ?? ""
        let age = Int16(ageTextField.text ?? "0") ?? 0
        let id = additionalTextField.text ?? ""
        
        let selectedIndex = genderSegment.selectedSegmentIndex
        
        var gender = ""
        if selectedIndex == 0 {
            gender = "Male"
        } else if selectedIndex == 1 {
            gender = "Female"
        } else {
            gender = "Other"
        }
        
        // Validation
        // MARK: - Validation
        if name.isEmpty {
            showAlert("Name field cannot be empty.\nPlease enter the person's name.")
            return
        }
        
        if ageTextField.text?.isEmpty ?? true {
            showAlert("Age field cannot be empty.\nPlease enter a valid age.")
            return
        }
        
        if age <= 0 {
            showAlert("Invalid Age.\nAge must be a valid number.")
            return
        }
        
        if genderSegment.selectedSegmentIndex == UISegmentedControl.noSegment {
            showAlert("Please select a gender.")
            return
        }
        
        if id.isEmpty {
            if isStudent {
                showAlert("Roll Number is required.\nPlease enter the student's roll number.")
            } else {
                showAlert("Employee ID is required.\nPlease enter the employee ID.")
            }
            return
        }
        
        
        // SAVE using CoreDataManager
        if isStudent {
            CoreDataManager.shared.addStudent(
                name: name,
                age: age,
                gender: gender,
                rollNo: id
            )
        } else {
            CoreDataManager.shared.addTeacher(
                name: name,
                age: age,
                gender: gender,
                empID: id
            )
        }
        
        self.dismiss(animated: true)
    }

    func showAlert(_ msg: String) {
        let alert = UIAlertController(title: "Error", message: msg, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
    
    @IBAction func closeButtonTapped(_ sender: Any) {
        self.dismiss(animated: true)
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        if textField == nameTextField {
            ageTextField.becomeFirstResponder()
        } else if textField == ageTextField {
            additionalTextField.becomeFirstResponder()
        } else {
            textField.resignFirstResponder() // last field hides keyboard
        }
        return true
    }

    @objc func hideKeyboard(_ sender: Any) {
        view.endEditing(true)
    }
    
}
