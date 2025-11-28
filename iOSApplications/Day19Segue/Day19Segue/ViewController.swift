//
//  ViewController.swift
//  Day19Segue
//
//  Created by Shreya Sunil on 10/11/25.
//

import UIKit

struct Fruit {
    let name: String
    let color: String
    let description: String
    let imageName: String   // name of image in Assets.xcassets

    // Optional: computed property to get UIImage directly
    var image: UIImage? {
        return UIImage(named: imageName)
    }
}


class ViewController: UIViewController {
    
    @IBOutlet weak var appleButton: UIButton!
    @IBOutlet weak var strawberryButton: UIButton!
    @IBOutlet weak var bananaButton: UIButton!
    
    // Fruits selected (True/False)
    var isAppleSelected = false
    var isBananaSelected = false
    var isStrawberrySelected = false
    
    var selectedFruitButton: Fruit?
    
    let apple = Fruit(
        name: "Apple",
        color: "Red",
        description: """
    Apples are crisp, sweet, and refreshing fruits that come in many varieties like Fuji, Honeycrisp, and Granny Smith. 
    They are rich in fiber, antioxidants, and vitamin C, making them one of the most popular fruits in the world. 
    Apples are often eaten raw, baked into pies, or pressed into juice and cider. 
    Their balance of sweetness and tartness makes them perfect for both snacks and desserts.
    """,
        imageName: "apple"
    )

    let strawberry = Fruit(
        name: "Strawberry",
        color: "Bright Red",
        description: """
    Strawberries are juicy, heart-shaped berries known for their vibrant red color, delicate texture, and irresistible sweetness. 
    They are packed with vitamin C, antioxidants, and manganese, making them both delicious and nutritious. 
    Their natural sweetness and aroma make them one of the most beloved fruits worldwide, often used in everything from breakfast cereals to gourmet desserts. 

    During summer, strawberries are enjoyed fresh with cream, dipped in chocolate, or added to refreshing fruit salads. 
    They can also be blended into smoothies, layered in cakes, or transformed into jams and preserves that capture their sweetness all year long. 
    Farmers around the world cultivate several varieties, each with its own balance of tang and sugar, from the classic garden strawberry to smaller, more fragrant wild ones. 

    Beyond their flavor, strawberries have a charming history — they’ve been a symbol of love and purity for centuries. 
    In many cultures, they’re associated with romance and freshness, often featured in festivals and summer celebrations. 
    Their bright color and natural sheen make them a feast for both the eyes and the palate. 

    Whether enjoyed fresh from the garden, baked into pastries, or blended into a chilled milkshake, strawberries bring a burst of happiness with every bite. 
    Their mix of sweetness, freshness, and fragrance makes them truly one of nature’s most perfect creations.
    """,
        imageName: "strawberry"
    )


    let banana = Fruit(
        name: "Banana",
        color: "Yellow",
        description: """
    Bananas are soft, creamy fruits that are naturally sweet and incredibly convenient to eat. 
    They are packed with potassium, vitamin B6, and energy-boosting carbohydrates, making them a favorite among athletes and busy people. 
    Ripe bananas can be eaten plain, blended into smoothies, or used in baking — especially in banana bread. 
    In many cultures, bananas are also used in savory dishes and tropical desserts. 
    Their versatility and smooth texture make them one of the most comforting fruits on the planet.
    """,
        imageName: "banana"
    )

    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        title = "Fruits"
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Identify which segue was triggered
        if let destination = segue.destination as? FruitsViewController {
            switch segue.identifier {
                case "appleSegue":
                    selectedFruitButton = apple
                case "bananaSegue":
                    selectedFruitButton = banana
                case "strawberrySegue":
                    selectedFruitButton = strawberry
                default:
                    break
                }
            destination.fruit = selectedFruitButton
        }
        
    }
    
    // MARK: - Unwind Segue
    @IBAction func unwindToFirstVC(_ segue: UIStoryboardSegue) {
            guard let detailVC = segue.source as? FruitsViewController,
                  let selectedFruit = detailVC.selectedFruit else { return }
            
            // Reset all
            isAppleSelected = false
            isBananaSelected = false
            isStrawberrySelected = false
            
            // Update the correct one
            switch selectedFruit {
            case "Apple":
                isAppleSelected = true
            case "Banana":
                isBananaSelected = true
            case "Strawberry":
                isStrawberrySelected = true
            default:
                break
            }
            
            // Update UI
            updateButtonColors()
        }
        
        private func updateButtonColors() {
            appleButton.backgroundColor = isAppleSelected ? .systemGreen : .systemBackground
            bananaButton.backgroundColor = isBananaSelected ? .systemGreen : .systemBackground
            strawberryButton.backgroundColor = isStrawberrySelected ? .systemGreen : .systemBackground
        }
}

