// Optionals

var name : String? = "Alex"
 if name == nil {
   print("Name is empty")
 } else {
   print(name!)
 }

 var n1 = name ?? "Shreya"
 if let n2 = name {
     print(name ?? "Name is empty")
 }

 func getName(name : String?) {
   guard let n2 = name else {
     print("No name")
     return
   }
   print(n2)
 }
 getName(name: "shreya")

struct Person {
  let name : String?
}

let person = Person(name: "shreya")
print(person.name!.uppercased())
