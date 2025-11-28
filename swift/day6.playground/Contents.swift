// 1. What is the difference between the "==" operator and the "===" operator in Swift?
// Explain with example
print("Q1")
// Struct
struct Person: Equatable {
    var name: String
}

let person1 = Person(name: "Shreya")
let person2 = Person(name: "Shreya")

print(person1 == person2)  // True (Same value)
// print(person1 === person2)


// Class
class Student {
    var name: String
    init(name: String) {
        self.name = name
    }
}

let student1 = Student(name: "Shreya")
let student2 = Student(name: "Shreya")
let student3 = student1

// print(student1 == student2) // Error
print(student1 === student2) // False (Different memory location)
print(student1 === student3) // True


//2. Write a Swift function to perform a Binary search on a sorted array of integers.
// Print the index of the target element if found, or message if not found.

print("Q2")

func binary_search(arr: [Int], search num: Int) {
    var left = 0
    var right = arr.count - 1
    var mid : Int

    while left <= right {
        mid = (left + right) / 2
        if arr[mid] == num {
            print("Element found at index \(mid)")
            return
        }
        else if num < arr[mid] {
            right = mid - 1
        }
        else {
            left = mid + 1
        }
    }
    print("Element not found")
}

let numbers = [2, 4, 6, 8, 10, 12, 14]
binary_search(arr: numbers, search: 10)
binary_search(arr: numbers, search: 100)


// 3. What are nestedTypes in swift show with example?

print("Q3")
struct Students {
    var name: String
    
    struct Marks {
        var math: Int
        var science: Int
    }
    
    var marks: Marks   // <-- property name should match what you use later
}

let studentA = Students(name: "Shreya", marks: Students.Marks(math: 85, science: 90))
print("\(studentA.name)'s Science Marks: \(studentA.marks.science)")


// 4. Give a coding example in swift for Multiple-inheritance.

print("Q4")
protocol Walkable {
    func walk()
}

protocol Talkable {
    func talk()
}

class Person1: Walkable, Talkable {
    func walk() {
        print("Person is walking")
    }
    func talk() {
        print("Person is talking")
    }
}

let p = Person1()
p.walk()
p.talk()


// 5. Show basic calculator operations using Swift enum.

print("Q5")

enum Calculator {
    case add(Int,Int)
    case subtract(Int,Int)
    case multiply(Int,Int)
    case divide(Int,Int)

    func result() -> Int {
        switch self {
        case .add(let a, let b): return a + b
        case .subtract(let a, let b): return a - b
        case .multiply(let a, let b): return a * b
        case .divide(let a, let b): return a / b
        }
    }
}

let sum = Calculator.add(10, 5)
let product = Calculator.multiply(4, 3)

print("Sum:", sum.result())
print("Product:", product.result())
