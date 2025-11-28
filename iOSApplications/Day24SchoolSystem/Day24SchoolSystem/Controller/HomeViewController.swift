//
//  ViewController.swift
//  Day24SchoolSystem
//
//  Created by Shreya Sunil on 18/11/25.
//

import UIKit

class HomeViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if let destination = segue.destination as? DetailsViewController {

            if segue.identifier == "showStudents" {
                destination.isStudent = true
            }
            else if segue.identifier == "showTeachers" {
                destination.isStudent = false
            }
        }
    }


}

