// let greet = { (name: String) -> String in
//     return "Hello, \(name)!"
// }

// print(greet("Shreya")) // Output: Hello, Shreya!

// func performOperation(_ a: Int, _ b: Int, _ operation: (Int, Int) -> Int) -> Int {
//     return operation(a, b)
// }

// let sum = performOperation(10, 20) { (x, y) in x * y }
// print(sum) // 8


// let product = performOperation(3, 5) { x, y in
//     x * y
// }
// print(product) // 15

// let numbers = [1, 2, 3, 4]
// let squares = numbers.map { $0 * $0 }  // Uses shorthand $0

// let add = { (a: Int, b: Int) -> Int in
//     return a + b
// }

// print(add(2, 3)) // 5

// func calculate(_ a: Int, _ b: Int, using operation: (Int, Int) -> Int) -> Int {
//     return operation(a, b)
// }

// let result = calculate(5, 3) { (a: Int, b: Int) -> Int in
//     return a + b
// }
// print(result) // 8

// let sum = calculate(5, 3) { (a, b) in
//     a + b
// }
// print(sum) // 8




// func makeIncrementer(by amount: Int) -> () -> Int {
//     var total = 0
//     return {
//         total += amount
//         return total
//     }
// }

// let incrementByFive = makeIncrementer(by: 5)
// print(incrementByFive()) // 5
// print(incrementByFive()) // 10
// print(incrementByFive()) // 15


// var completionHandlers: [() -> Void] = []

// func addHandler(handler: @escaping () -> Void) {
//   completionHandlers.append(handler)
// }

// addHandler {
//   print("Handler 1 executed")
// }

// addHandler {
//   print("Handler 2 executed")
// }

// // Later in code
// for handler in completionHandlers {
//   handler()
// }


// import Foundation

// var storedClosures: [() -> Void] = []

// func addClosure(handler: @escaping () -> Void) {
//     print("Step 1: Inside addClosure function")
//     handler()
//     print("Step 2: Closure stored in array")
// }

// print("Step 0: Start of program")

// // Add a closure
// addClosure {
//     print("Step 3: Executing stored closure")
// }

// print("Step 4: After calling addClosure")

// // Execute closures later
// print("Step 5: Executing all stored closures")
// for closure in storedClosures {
//     closure()
// }
// print("Step 6: Finished executing closures")

// func testEscaping(handler: () -> Void) {
//     print("Inside function")
//     handler() // still executed immediately
//     print("Closing function")
// }

// testEscaping {
//     print("Closure executed")
// }


// func printMessage(_ message: @autoclosure () -> String) {
//     // print("Message:", message())
//     print(message())
// }

// printMessage("Hello!") // "Hello!" is automatically wrapped in a closure


func printIfTrue(_ condition: @autoclosure () -> Bool) {
    if condition() {
        print("Condition is true!")
    }
}

printIfTrue( 5 > 3 )   // Must use closure syntax
