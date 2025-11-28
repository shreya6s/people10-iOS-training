import Foundation

// 1. SOLID Principles - simple Swift examples

// S - Single Responsibility
class ReportPrinter {
    func printReport() {
        print("Printing report...")
    }
}
class ReportSaver {
    func saveReport() {
        print("Saving report...")
    }
}

// O - Open/Closed
protocol Shape {
    func area() -> Double
}
class Circle: Shape {
    var radius: Double
    init(radius: Double) { self.radius = radius }
    func area() -> Double { .pi * radius * radius }
}
class Square: Shape {
    var side: Double
    init(side: Double) { self.side = side }
    func area() -> Double { side * side }
}

// L - Liskov Substitution
class Bird {
    func fly() { print("Flying...") }
}
class Sparrow: Bird {}
let bird: Bird = Sparrow()
bird.fly()

// I - Interface Segregation
protocol Printer {
    func printDoc()
}
protocol Scanner {
    func scanDoc()
}
class AllInOne: Printer, Scanner {
    func printDoc() { print("Printing...") }
    func scanDoc() { print("Scanning...") }
}
class SimplePrinter: Printer {
    func printDoc() { print("Just printing...") }
}

// D - Dependency Inversion
protocol Engine {
    func start()
}
class PetrolEngine: Engine {
    func start() { print("Petrol engine started") }
}
class Car {
    let engine: Engine
    init(engine: Engine) { self.engine = engine }
    func drive() { engine.start() }
}
let car = Car(engine: PetrolEngine())
car.drive()


// 2. Design Patterns - Classifications and simple examples

// Creational - Singleton
class Logger {
    @MainActor static let shared = Logger()
    private init() {}
    func log(_ msg: String) { print("Log:", msg) }
}
Logger.shared.log("App started")

// Structural - Adapter
protocol NewCharger {
    func chargePhone()
}
class OldCharger {
    func chargeWithUSB() { print("Charging with USB cable") }
}
class ChargerAdapter: NewCharger {
    private let oldCharger = OldCharger()
    func chargePhone() {
        oldCharger.chargeWithUSB()
    }
}
let charger = ChargerAdapter()
charger.chargePhone()

// Behavioral - Observer
protocol Subscriber {
    func update(message: String)
}
class Channel {
    var subscribers = [Subscriber]()
    func add(_ sub: Subscriber) { subscribers.append(sub) }
    func notify(message: String) {
        for sub in subscribers { sub.update(message: message) }
    }
}
class User: Subscriber {
    var name: String
    init(name: String) { self.name = name }
    func update(message: String) {
        print("\(name) received:", message)
    }
}
let yt = Channel()
let user1 = User(name: "Shreya")
let user2 = User(name: "Ava")
yt.add(user1)
yt.add(user2)
yt.notify(message: "New video uploaded!")
