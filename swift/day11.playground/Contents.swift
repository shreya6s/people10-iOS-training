//// 1. Explain Memory management in swift using examples
//class Teacher {
//    var name: String
//    var student: Student?
//    init(name: String) { self.name = name }
//    deinit { print("\(name) is deinitialized") }
//}
//
//class Student {
//    var name: String
//    weak var teacher: Teacher? // weak prevents strong cycle
//    init(name: String) { self.name = name }
//    deinit { print("\(name) is deinitialized") }
//}
//
//var teacher: Teacher? = Teacher(name: "Mrs. Smith")
//var student: Student? = Student(name: "Shreya")
//
//teacher!.student = student
//student!.teacher = teacher
//
//teacher = nil
//student = nil

// 2. What are Task Groups and  Actors in swift?

func fetchData(from source: String) async -> String {
    try? await Task.sleep(nanoseconds: 1_000_000_000) // simulate delay
    return "Data from \(source)"
}

func fetchAllData() async {
    await withTaskGroup(of: String.self) { group in
        let sources = ["Server A", "Server B", "Server C"]
        
        for source in sources {
            group.addTask {
                await fetchData(from: source)
            }
        }
        
        for await result in group {
            print(result)
        }
    }
}

//Task {
//    await fetchAllData()
//}

actor BankAccount {
    var balance = 0
    
    func deposit(amount: Int) {
        balance += amount
        print("Deposited \(amount), current balance = \(balance)")
    }
    
    func getBalance() -> Int {
        return balance
    }
}

let account = BankAccount()

//// Two tasks run concurrently
//Task {
//    await account.deposit(amount: 100)
//    print("Task 1 balance: \(await account.getBalance())")
//}
//
//Task {
//    await account.deposit(amount: 200)
//    print("Task 2 balance: \(await account.getBalance())")
//}


// 3. Illustrate basic Data structures (stack & Queue) and their basic operations in swift , using Generics.

// STACK

struct Stack<Element> {
    private var items: [Element] = []
    
    // Push: add an element on top
    mutating func push(_ item: Element) {
        items.append(item)
    }
    
    // Pop: remove and return the top element
    mutating func pop() -> Element? {
        return items.popLast()
    }
    
    // Peek: view top element without removing
    func peek() -> Element? {
        return items.last
    }
    
    // Check if stack is empty
    func isEmpty() -> Bool {
        return items.isEmpty
    }
}

var stack = Stack<Int>()
stack.push(10)
stack.push(20)
stack.push(30)
print(stack.peek()!)   // 30
print(stack.pop()!)    // 30
print(stack.pop()!)    // 20
print(stack.isEmpty()) // false


struct Queue<Element> {
    private var items: [Element] = []
    
    // Enqueue: add element at end
    mutating func enqueue(_ item: Element) {
        items.append(item)
    }
    
    // Dequeue: remove element from front
    mutating func dequeue() -> Element? {
        if items.isEmpty { return nil }
        return items.removeFirst()
    }
    
    // Peek: view front element without removing
    func peek() -> Element? {
        return items.first
    }
    
    // Check if queue is empty
    func isEmpty() -> Bool {
        return items.isEmpty
    }
}

var queue = Queue<String>()
queue.enqueue("A")
queue.enqueue("B")
queue.enqueue("C")

print(queue.peek()!)    // A
print(queue.dequeue()!) // A
print(queue.dequeue()!) // B
print(queue.isEmpty())  // false
