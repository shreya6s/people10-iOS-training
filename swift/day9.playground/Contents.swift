// Designated initializer

print("Designated initializer")

class Fruits {
  var name: String
  var color: String

  init(name: String, color: String) {
    self.name = name
    self.color = color
  }
}

let apple = Fruits(name: "Apple", color: "Red")
print(apple.name)

// Convenience initializer

print("Convenience initializer")

class Fruits2 {
  var name: String
  var color: String

  init(name: String, color: String) {
    self.name = name
    self.color = color
  }

  convenience init(name: String) {
    self.init(name: name, color: "Red")
  }
}

let apple2 = Fruits2(name: "Apple")
print(apple2.color)

// Failable initializers

print("Failable initializer:")

class Fruits3 {
  var name: String
  var color: String

  init?(name: String, color: String) {
    
    if name.isEmpty || color.isEmpty {
      return nil
    }
    self.name = name
    self.color = color
  }

}

let apple3 = Fruits3(name: "Apple", color: "")
print(apple3 ?? "no memory allocated")

//Automatic Initializer

print("Automatic Initializer")
print("Default Initializer:")

struct Person {
  var name = "Shreya"
}

let p = Person()
print(p.name)

print("Memberwise Initializer:")

struct Person2 {
  var name: String
  var age: Int
}

let p2 = Person2(name: "Shreya", age: 22)
print(p2.name,p2.age)

