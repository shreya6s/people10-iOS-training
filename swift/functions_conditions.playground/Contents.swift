 // switch

 let number = 8

 switch number {
   case 5 : print(5)
   fallthrough
   case 6,10 : print("6,10")
   case 4...15 : print("Minor")
   case let x where x % 2 == 0 : print("even")
   default : print("default")
 }


// // Functions
//func minmax(_ a: Int, and b: Int = 40) -> (min: Int, max: Int) {
//  return (a,b)
//}
//
//let number = 10
//let mn = minmax(number, and: 10)
//print(mn.min)
//print(mn.max)
//// print(minmax(number, and: 10))



////Any
// var arr : [Any?] = ["Shreya",22,nil]
// arr[2] = 111
// print(arr)


//// Dictionaries
// var dict : [Int : String] = [
//   1 : "abc",
//   2 : "cdf"
// ]

// print(dict[2])

// dict[3] = "shshs"
// print(dict)
// print(dict.keys)
// print(dict.values)



//// Loops
// var arr = [1,2,3,4,5]

// for a in arr {
//   print(a)
// }
// print("####")
// var i = 1

// while i <= 5 {
//   print(i)
//   i += 1
// }

// repeat {
//   // if i % 2 == 0 {
//   //   print(i)
//   // }
//   if i == 6 {
//     continue
//   }
//   print(i)
//   i += 1
// } while i <= 10
