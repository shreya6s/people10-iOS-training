//
//  ContactDetailsViewController.swift
//  day18-xib
//
//  Created by Shreya Sunil on 08/11/25.
//

import UIKit

class ContactDetailsViewController: UIViewController {

    @IBOutlet weak var profileImage: UIImageView!
    
    @IBOutlet weak var nameLabel: UILabel!
    
    @IBOutlet weak var phoneLabel: UILabel!
    var contact: Contact? // This will be passed from the previous screen

    override func viewDidLoad() {
        super.viewDidLoad()
        if let contact = contact {
            nameLabel.text = contact.name
            phoneLabel.text = contact.phone
            profileImage.image = UIImage(named: contact.imageName) ?? UIImage(named: "default")
        }
    }
}


    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */


