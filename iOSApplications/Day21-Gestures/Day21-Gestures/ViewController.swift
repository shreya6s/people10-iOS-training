//
//  ViewController.swift
//  Day21-Gestures
//
//  Created by Shreya Sunil on 12/11/25.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var redView: UIView!
    @IBOutlet weak var blueView: UIView!
    @IBOutlet weak var greenView: UIView!
    @IBOutlet weak var yellowView: UIView!

    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Enable interaction
        [redView, blueView, greenView, yellowView].forEach { box in
            box?.isUserInteractionEnabled = true
        }
        
        // 1️⃣ Tap Gesture on Red Box
        let tap = UITapGestureRecognizer(target: self, action: #selector(handleTap))
        redView.addGestureRecognizer(tap)
        
        // 2️⃣ Swipe Gesture on Blue Box
        let swipe = UISwipeGestureRecognizer(target: self, action: #selector(handleSwipe))
        swipe.direction = .right
        blueView.addGestureRecognizer(swipe)
        
        // 3️⃣ Long Press Gesture on Green Box
        let longPress = UILongPressGestureRecognizer(target: self, action: #selector(handleLongPress))
        greenView.addGestureRecognizer(longPress)
        
        // 4️⃣ Pinch + Rotate on Yellow Box
        let pinch = UIPinchGestureRecognizer(target: self, action: #selector(handlePinch(_:)))
        let rotate = UIRotationGestureRecognizer(target: self, action: #selector(handleRotate(_:)))
        pinch.delegate = self
        rotate.delegate = self
        yellowView.addGestureRecognizer(pinch)
        yellowView.addGestureRecognizer(rotate)
    }

    
    @objc func handleTap() {
        redView.backgroundColor = .systemPink
        print("Red box tapped!")
    }

    @objc func handleSwipe() {
        UIView.animate(withDuration: 0.3) {
            self.blueView.frame.origin.x += 50
        }
        print("Blue box swiped!")
    }

    @objc func handleLongPress() {
        greenView.backgroundColor = .purple
        print("Green box long pressed!")
    }

    @objc func handlePinch(_ sender: UIPinchGestureRecognizer) {
        guard let view = sender.view else { return }
        view.transform = view.transform.scaledBy(x: sender.scale, y: sender.scale)
        sender.scale = 1
    }

    @objc func handleRotate(_ sender: UIRotationGestureRecognizer) {
        guard let view = sender.view else { return }
        view.transform = view.transform.rotated(by: sender.rotation)
        sender.rotation = 0
    }

}


extension ViewController: UIGestureRecognizerDelegate {
    func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer,
                           shouldRecognizeSimultaneouslyWith otherGestureRecognizer: UIGestureRecognizer) -> Bool {
        return true
    }
}

