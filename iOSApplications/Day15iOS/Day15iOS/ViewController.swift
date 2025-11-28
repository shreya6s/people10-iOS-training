//
//  ViewController.swift
//  Day15iOS
//
//  Created by Shreya Sunil on 04/11/25.
//

import UIKit

class ViewController: UIViewController, UITextFieldDelegate {

    @IBOutlet weak var myLabel: UILabel!
    @IBOutlet weak var myText: UITextField!
    @IBOutlet weak var myButton: UIButton!
    @IBOutlet weak var mySwitch: UISwitch!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        myText.becomeFirstResponder()
        
        // for tapping outside keyboard
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        view.addGestureRecognizer(tapGesture)
        
        // for return key in keyboard
        myText.delegate = self

    }
    
    
    // make text field as first responder
    
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
            textField.resignFirstResponder() // hides the keyboard
            return true
        }

    @IBAction func myButtonClicked(_ sender: Any) {
        if let name = myText.text, !name.isEmpty {
            myLabel.text = "Hello, \(name)"
        } else {
            myLabel.text = "Hello"
        }
    }
    
    @IBAction func toggleMode(_ sender: Any) {
        if mySwitch.isOn {
            overrideUserInterfaceStyle = .dark
        } else {
            overrideUserInterfaceStyle = .light
        }
        
    }
    
    @objc func dismissKeyboard() {
        view.endEditing(true) // dismisses keyboard for any text field or text view
    }

}

