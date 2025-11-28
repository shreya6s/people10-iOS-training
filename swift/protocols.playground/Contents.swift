import Foundation

protocol addition {
  var message : String { get }
  func add()
}

struct Person : addition {
  var name : String
  var value : [Int]
  var message : String
  func add() {
    print("adding")
  }
}

class People : addition {
  var name : String
  var values : [String]
  var message : String

  init(name: String, values: [String], message: String){
    self.name = name
    self.values = values
    self.message = message
  }

  func add() {
    values.append(name)
    print(values)
  }
}

var person1 = Person(name: "Shreya", value: [1,2,3,4], message: "Message1")
person1.add()

var people1 = People(name: "Renu", values: ["Priya","Sam"], message: "Message2")
people1.add()
person1.message = "modifying"
print(person1.message)


///////////////////////////////////////////////


protocol Greeting {
  var name: String {get set}
  func greet()
}

struct GoodMorning: Greeting {
    var name : String = "Shreya"
    func greet() {
    print("Good Morning \(name)!")
  }
}

var g = GoodMorning()
g.greet()
