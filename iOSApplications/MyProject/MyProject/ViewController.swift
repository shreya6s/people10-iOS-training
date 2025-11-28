//
//  ViewController.swift
//  MyProject
//
//  Created by Shreya Sunil on 03/11/25.
//

import UIKit

//class ViewController: UIViewController {
//
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        // Do any additional setup after loading the view.
//    }
//
//
//}

// MARK: - First View Controller
class FirstViewController: UIViewController {
    
    var user: String?
        let messageLabel = UILabel() // Step 1: create label
        
        override func viewDidLoad() {
            super.viewDidLoad()
            print("FirstVC - viewDidLoad")
            
            // Background color
            view.backgroundColor = .white
            
            // Step 2: Setup label
            messageLabel.text = "No message yet"
            messageLabel.textAlignment = .center
            messageLabel.textColor = .black
            messageLabel.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview(messageLabel)
            
            // Step 3: Add Button
            let button = UIButton(type: .system)
            button.setTitle("Go to Second VC", for: .normal)
            button.setTitleColor(.systemBlue, for: .normal)
            button.addTarget(self, action: #selector(goToSecondVC), for: .touchUpInside)
            button.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview(button)

            // Step 4: Layout
            NSLayoutConstraint.activate([
                messageLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
                messageLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -40),
                
                button.centerXAnchor.constraint(equalTo: view.centerXAnchor),
                button.topAnchor.constraint(equalTo: messageLabel.bottomAnchor, constant: 20),
                button.heightAnchor.constraint(equalToConstant: 50)
            ])
        }

        @objc func goToSecondVC() {
            let secondVC = SecondViewController()
            
            // Step 5: Set the closure to update label
            secondVC.onDataBack = { [weak self] message in
                self?.messageLabel.text = message
            }

            secondVC.name = "Hello from FirstVC!"
//            //present
//            present(secondVC, animated: true)
//            
            //push
            navigationController?.pushViewController(secondVC, animated: true)
        }}

// MARK: - Second View Controller
class SecondViewController: UIViewController {

    var name : String?
    var onDataBack : ((String) -> Void)?
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemGreen
        print("SecondVC - viewDidLoad")

        let button = UIButton(type: .system)
        button.setTitle(name, for: .normal)
        button.addTarget(self, action: #selector(goBack), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(button)

        NSLayoutConstraint.activate([
            button.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            button.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            button.heightAnchor.constraint(equalToConstant: 50)
        ])
    }


    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        print("SecondVC - viewWillAppear")
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        print("SecondVC - viewDidAppear")
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        print("SecondVC - viewWillDisappear")
    }

    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        print("SecondVC - viewDidDisappear")
    }

    @objc func goBack() {
        
        onDataBack?("Hi back from SecondVC!")
        
//        // present
//        dismiss(animated: true)
        
        // pop
        navigationController?.popViewController(animated: true)

    }
}
