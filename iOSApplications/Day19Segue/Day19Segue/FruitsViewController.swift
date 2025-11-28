//
//  FruitsViewController.swift
//  Day19Segue
//
//  Created by Shreya Sunil on 10/11/25.
//

import UIKit

class FruitsViewController: UIViewController {
        
    @IBOutlet weak var fruitImage: UIImageView!
    @IBOutlet weak var fruitName: UILabel!
    @IBOutlet weak var fruitColor: UILabel!
    @IBOutlet weak var fruitDescription: UILabel!
    
    var selectedFruit: String?
    var fruit: Fruit?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if let fruit = fruit {
            fruitName.text = fruit.name
            fruitImage.image = fruit.image
            fruitColor.text = fruit.color
            fruitDescription.text = fruit.description
            selectedFruit = fruit.name
        }
        // Do any additional setup after loading the view.
        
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
