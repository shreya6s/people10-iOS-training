// 1. Illustrate how to resolve a strong reference cycle between a closure by defining a capture list.

class Teacher {
    var name: String
    weak var student: Student?
    init(name: String) { self.name = name }
    deinit { print("\(name) is being deinitialized") }
}

class Student {
    var name: String
    weak var teacher: Teacher?
    init(name: String) { self.name = name }
    deinit { print("\(name) is being deinitialized") }
}

var t: Teacher? = Teacher(name: "Mr. John")
var s: Student? = Student(name: "Alice")

t!.student = s
s!.teacher = t

t = nil
s = nil


//class MessagePrinter {
//    var message = "Hello!"
//    
//    lazy var printMessage = {
//        print(self.message)
//    }
//    deinit { print("Printer is being deinitialized") }
//}
//
//var printer: MessagePrinter? = MessagePrinter()
//printer!.printMessage()
//printer = nil


class MessagePrinter {
    var message = "Hello!"
    
    lazy var printMessage = { [weak self] in
        print(self?.message ?? "No message")
    }
    
    deinit {
        print("MessagePrinter deinitialized")
    }
}

var printer: MessagePrinter? = MessagePrinter()
printer!.printMessage()
printer = nil //



// 2. Differentiate Parallelism versus concurrency with examples.

//Concurrent
print("Start")
func task(_ name: String) async {
    for i in 1...3 {
        print("\(name) \(i)")
        try? await Task.sleep(nanoseconds: 1_000_000_000) // 1 second
    }
}

Task {
    print("Starting concurrent-looking tasks...")
    await task("Task1🤍")
    await task("Task2🐻‍❄️")
    print("All done!")
}

print("End")

//
//
//// Parallel
//
//Task {
//    print("Starting truly parallel tasks...")
//
//    async let first: () = task("Task1🍎")
//    async let second: () = task("Task2🍌")
//
//    await (first, second)
//    print("All done!")
//}

