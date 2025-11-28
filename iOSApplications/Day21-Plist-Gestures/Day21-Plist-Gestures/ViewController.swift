//
//  ViewController.swift
//  Day21-Plist-Gestures
//
//  Created by Shreya Sunil on 12/11/25.
//

import UIKit

class ViewController: UIViewController {
    
    var shapeColors: [String: String] = [:]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.isMultipleTouchEnabled = true
        view.backgroundColor = .white
        loadPlist()
        setupShapes()
    }

    func loadPlist() {
        if let path = Bundle.main.path(forResource: "Shapes", ofType: "plist"),
           let dict = NSDictionary(contentsOfFile: path) as? [String: String] {
            shapeColors = dict
            print("Loaded from plist:", dict)
        } else {
            print("Could not load plist")
        }
    }

    func setupShapes() {
        // 🔹 Square
        let square = UIView(frame: CGRect(x: 50, y: 150, width: 100, height: 100))
        square.backgroundColor = colorFromName(shapeColors["SquareColor"] ?? "red")
        view.addSubview(square)

        // 🔹 Circle
        let circle = UIView(frame: CGRect(x: 200, y: 150, width: 100, height: 100))
        circle.layer.cornerRadius = 50
        circle.backgroundColor = colorFromName(shapeColors["CircleColor"] ?? "blue")
        view.addSubview(circle)

        // 🔹 Rectangle
        let rectangle = UIView(frame: CGRect(x: 125, y: 300, width: 150, height: 80))
        rectangle.backgroundColor = colorFromName(shapeColors["RectangleColor"] ?? "green")
        view.addSubview(rectangle)

        // Add gestures to all shapes
        [square, circle, rectangle].forEach { addGestures(to: $0) }
    }

    func addGestures(to shape: UIView) {
        shape.isUserInteractionEnabled = true

        let tap = UITapGestureRecognizer(target: self, action: #selector(handleTap(_:)))
        let pan = UIPanGestureRecognizer(target: self, action: #selector(handlePan(_:)))

//        let swipe = UISwipeGestureRecognizer(target: self, action: #selector(handleSwipe(_:)))

        shape.addGestureRecognizer(tap)
        shape.addGestureRecognizer(pan)
//        shape.addGestureRecognizer(swipe)
    }

    @objc func handleTap(_ sender: UITapGestureRecognizer) {
        sender.view?.backgroundColor = .random()
    }
    
    @objc func handlePan(_ sender: UIPanGestureRecognizer) {
        guard let shape = sender.view else { return }

        let translation = sender.translation(in: view)

        // Move shape with finger
        shape.center = CGPoint(
            x: shape.center.x + translation.x,
            y: shape.center.y + translation.y
        )

        // Reset translation value so movement stays smooth
        sender.setTranslation(.zero, in: view)
    }


    @objc func handleSwipe(_ sender: UISwipeGestureRecognizer) {
        sender.view?.center.x += 50
    }
    
    //TODO: Views should be dragged anywhere in the screen both directions
    
    // Helper to map plist color name → UIColor
    func colorFromName(_ name: String) -> UIColor {
        switch name.lowercased() {
        case "red": return .systemRed
        case "blue": return .systemBlue
        case "green": return .systemGreen
        case "yellow": return .systemYellow
        case "orange": return .systemOrange
        case "purple": return .systemPurple
        case "pink": return .systemPink
        case "gray": return .systemGray
        default: return .lightGray
        }
    }
}

extension UIColor {
    static func random() -> UIColor {
        UIColor(red: .random(in: 0...1),
                green: .random(in: 0...1),
                blue: .random(in: 0...1),
                alpha: 1)
    }
}
