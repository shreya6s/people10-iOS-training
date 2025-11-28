// Hands on practice:
// 1. Illustrate sleepAsync() and Task.sleep() to demonstrate the differences.

//import Foundation
//
//// Simulating sleepAsync()
//
//func sleepAsync(seconds: UInt32) async {
//    await withCheckedContinuation { continuation in
//        DispatchQueue.global().asyncAfter(deadline: .now() + .seconds(Int(seconds))) {
//            continuation.resume()
//        }
//    }
//}
//
//// Using sleepAsync()
//func demoSleepAsync() async {
//    print("➡️ sleepAsync() demo started")
//    await sleepAsync(seconds: 2)
//    print("✅ Finished after 2 seconds using sleepAsync()")
//}
//
//// Using Task.sleep()
//func demoTaskSleep() async {
//    print("➡️ Task.sleep() demo started")
//    try? await Task.sleep(for: .seconds(2))
//    // try await Task.sleep(nanoseconds: 2_000_000_000)
//
//    print("✅ Finished after 2 seconds using Task.sleep()")
//}
//
//
//Task {
//    async let first: () = demoSleepAsync()
//    async let second: () = demoTaskSleep()
//    await (first, second)
//    print("🏁 Both demos completed")
//}

// 2. Show barrier task with example

//import Foundation
//
//Task.detached {
//    // Create a concurrent queue
//    let concurrentQueue = DispatchQueue(label: "com.example.barrierQueue", attributes: .concurrent)
//    
//    // Shared resource
//    var numbers = [1, 2, 3]
//    
//    // Read tasks (run concurrently)
//    for i in 1...3 {
//        concurrentQueue.async {
//            print("🔹 Reading task \(i): \(numbers)")
//        }
//    }
//    
//    // Barrier task — ensures exclusive write access
//    concurrentQueue.async(flags: .barrier) {
//        print("🚧 Barrier task started — writing...")
//        numbers.append(4)
//        print("✅ Barrier task finished — array updated: \(numbers)")
//    }
//    
//    // More read tasks (will wait until barrier is done)
//    for i in 4...6 {
//        concurrentQueue.async {
//            print("🔸 Reading task \(i): \(numbers)")
//        }
//    }
//    
//    print("🏁 All tasks submitted")
//    
//}

// 3. Illustrate TypeConstraint in Generics with classes and protocol types.

//protocols

protocol Fruit {
    func displayName()
}

class Apple: Fruit {
    func displayName() {
        print("I am an Apple")
    }
}

class Banana {
    var name: String = "Banana"
}

let a = Apple()
let b = Banana()

//Generics

func displayNames<T: Fruit>(_ item: T) {
    item.displayName()
}

displayNames(a)
//displayNames(b) // error


//class

class Category {
    func displayCategory() {
        print("Inside catgeory")
    }
}

class Movie: Category {
    var name = "Up!"
}

func displayCategory<T: Category>(_ item: T) {
    item.displayCategory()
}

let m = Movie()

displayCategory(m)
//displayCategory(b) // Error
