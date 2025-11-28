// 1. Execute Closures , give examples for each type.

print("Q1")
// Simple
let greet = {
    print("Simple Closure!")
}
greet()

// Parameters
let addNumbers = { (a: Int, b: Int) in
    print("Sum is \(a + b)")
}
addNumbers(5, 3)

// Return
let multiply = { (x: Int, y: Int) -> Int in
    return x * y
}
print("Product is \(multiply(4, 2))")

// Closure as a function parameter
func operate(a: Int, b: Int, operation: (Int, Int) -> Int) {
    print("Result:", operation(a, b))
}
operate(a: 6, b: 2, operation: { $0 - $1 })

// Trailing Closure
operate(a: 10, b: 1) { $0 - $1 }

// Escaping Closure
// Used when closure runs after the function returns
var completionHandlers: [() -> Void] = []

@MainActor func escapingExample(closure: @escaping () -> Void) {
    completionHandlers.append(closure)
}

escapingExample {
    print("This is an escaping closure (called later).")
}
print("Calling stored escaping closure:")
completionHandlers.first?()


// AutoClosure
// Automatically wraps an expression in a closure
func autoClosureExample(condition: @autoclosure () -> Bool) {
    if condition() {
        print("Condition is true!")
    } else {
        print("Condition is false!")
    }
}

let number = 10
autoClosureExample(condition: number > 5)




// 2. Write a function that calculates factorial recursively.

print("Q2")

func factorial(_ n: Int) -> Int {
    if n == 0 || n == 1 {
        return 1
    } else {
        return n * factorial(n - 1)
    }
}

print("Factorial of 5 is \(factorial(4))")

// 3. Remove duplicates from an array without using Set.
print("Q3")

let numbers = [1, 2, 3, 2, 4, 3, 5, 1]
var uniqueNumbers: [Int] = []

for num in numbers {
    if !uniqueNumbers.contains(num) {
        uniqueNumbers.append(num)
    }
}

print("Original:", numbers)
print("Without duplicates:", uniqueNumbers)

// 4. Create a protocol Vehicle with a property speed and a method drive().
// Use an extension to add a method stop() to Vehicle.

print("Q4")

protocol Vehicle {
    var speed: Int {get}
    func drive()
}

extension Vehicle {
    func stop() {
        print("Vehicle stopped.")
    }
}

struct Car: Vehicle {
    var speed: Int
    func drive() {
        print("Car is driving at \(speed) km/h")
    }
}

let myCar = Car(speed: 80)
myCar.drive()
myCar.stop()

// 5. Write a closure that sorts an array of strings by length.

print("Q5")
let names = ["Charlie", "Alice", "Bob", "Reeta"]
let sortedNames = names.sorted { $0.count < $1.count }
print("Sorted by length:", sortedNames)

// 6. Write a sorting function that uses a closure to sort an array of custom objects.

print("Q6")

struct Person {
    var name: String
    var age: Int
}

var people = [
    Person(name: "Alice", age: 25),
    Person(name: "Bob", age: 30),
    Person(name: "Charlie", age:20),
    Person(name: "Reeta", age: 55)
]

let sortedByAge = people.sorted { $0.age < $1.age }

for person in sortedByAge {
    print("\(person.name) : \(person.age)")
}
