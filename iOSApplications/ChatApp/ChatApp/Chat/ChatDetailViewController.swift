//
//  ChatDetailViewController.swift
//  ChatApp
//
//  Created by Shreya Sunil on 01/12/25.
//

import UIKit

class ChatDetailViewController: UIViewController {
    
    var chatUserName: String?

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.title = chatUserName

        // Do any additional setup after loading the view.
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.navigationController?.setNavigationBarHidden(false, animated: true)
    }

    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
