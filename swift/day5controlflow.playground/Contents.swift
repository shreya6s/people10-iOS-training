// for-in loop
for number in 1...3 {
    print("for-in loop: \(number)")
}

// forEach
let names = ["Shreya", "Sunil", "Swift"]
names.forEach { name in
    print("forEach: \(name)")
}

// while loop
var count = 1
while count <= 3 {
    print("while loop: \(count)")
    count += 1
}

// repeat-while loop
var num = 1
repeat {
    print("repeat-while: \(num)")
    num += 1
} while num <= 3

// switch
let fruit = "Apple"
switch fruit {
case "Apple":
    print("It's an apple!!")
case "Banana":
    print("It's a banana!!")
default:
    print("Unknown fruit")
}


// Method Overloading
class MathOperations {
    func add(a: Int, b: Int) -> Int {
        return a + b
    }
    func add(a: Double, b: Double) -> Double {
        return a + b
    }
}
let math = MathOperations()
print(math.add(a: 2, b: 3))
print(math.add(a: 2.5, b: 3.5))

// Method Overriding
class Animal {
    func sound() {
        print("Some sound")
    }
}
class Dog: Animal {
    override func sound() {
        print("Bark")
    }
}
let pet = Dog()
pet.sound()


// In-Out Parameters
func swapNumbers(a: inout Int, b: inout Int) {
    let temp = a
    a = b
    b = temp
}

var x = 10
var y = 20
swapNumbers(a: &x, b: &y)
print("x: \(x), y: \(y)")
