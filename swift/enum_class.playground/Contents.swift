import Foundation

// enum Planets: CaseIterable {
//   case Mercury, Venus, Earth
//   func description() -> String {
//     switch self {
//       case .Mercury : return "MEC"
//       case .Venus : return "Nearest"
//       case .Earth : return "my planet"
//     }
//   }

// }

// let myPlanet = Planets.Venus
// print(myPlanet)

// for planet in Planets.allCases {
//   print(planet.description())
// }

// let val = myPlanet.description()
// print(val)


// // Mutating
// enum LightSwitch {
//     case on, off

//     mutating func toggle() {
//         self = (self == .on) ? .off : .on
//     }
// }

// var bulb = LightSwitch.off
// bulb.toggle()
// print(bulb)


class DataLoader {
    lazy var data = loadData() // initialized only when accessed
    var firstname: String
    var lastname: String
    var fullname: String {
      return firstname + lastname
    }
    var counter = 0 {
      willSet(newvalue){
        print(counter)
        print("About to set \(newvalue)")
      }
      didSet {
        print("Value set to \(counter)")
      }
    }

    init(firstname: String, lastname: String){
      self.firstname = firstname
      self.lastname = lastname
    }

    func loadData() -> Int {
        print("Loading data...")
        counter += 1
        return counter
    }
}

let loader = DataLoader(firstname: "DatabaseLoader", lastname: "xyz")
// print("Before accessing data")
// print(loader.data) // Triggers 'Loading data...' only now
// print(loader.data)
// print(loader.data)
// print(loader.fullname)

loader.counter = 100
