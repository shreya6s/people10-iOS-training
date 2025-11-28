//ARRAY
var arr: [Int] = [10,20,50,15,2]
print(arr)

//Insertion
arr.append(99)
arr.insert(1000,at: 3)
print("Insertion:")
print(arr)

//Updation
arr[5] = 200
print("Updation:")
print(arr)

//Deletion
let removed = arr.remove(at: 3)
print("Removing \(removed) from the array")
print(arr)

arr.removeAll()
print("Array after removing all : \(arr)")

//Array
arr = [30,20,10,60,50,60]
print("New array : \(arr)")

//Search and info
print("Count : \(arr.count)")
print("Array contains 60? : \(arr.contains(60))")

if let ind = arr.firstIndex(of: 60) {
  print("60 at index \(ind)")
}

//Traverse
for (i,v) in arr.enumerated(){
  print("\(i) : \(v)")
}
print("\n")

// Map / Filter / Reduce / Sort
var doubled = arr.map {$0 * 2}
print("Map: \(doubled)")

var filtered = arr.filter {$0 % 3 == 0}
print("Filtered (divisible by 3) : \(filtered)")

var total = arr.reduce(0) {$0 + $1}
print("Sum : \(total)")

arr.sort()
print("Sorting in place: \(arr)")
arr.sort(by: >)

print("Descending: \(arr)")

var arr_sorted = arr.sorted()
var arr_sorted_desc = arr.sorted {$0 > $1}
print("New array sorted: \(arr_sorted)")
print("New array sorted desc: \(arr_sorted_desc)")




//SETS
var ss : Set<String> = ["Pink","Red","Blue","Yellow","Blue"]
print(ss)
print("\n")

// Insert
ss.insert("Green")
print("Inserting Green : \(ss)")

// Remove
ss.remove("Green")
print("Removing Green : \(ss)")

// Contains
print("Set contains Green? : \(ss.contains("Green"))")

print("\n")
// Set operations
let s1: Set = [10,20,30,40,50,60]
let s2: Set = [10,50,60,70,80]
print("Set operations:")
print("s1 = \(s1)")
print("s2 = \(s2)")

print("Union: \(s1.union(s2))")
print("Intersection: \(s1.intersection(s2))")
print("Subraction: \(s1.subtracting(s2))")
print("Symmetric Difference: \(s1.symmetricDifference(s2))")

//s1.formUnion(s2)
//s1.formIntersection(s2)
//s1.subtract(s2)
//s1.formSymmetricDifference(s2)

// Iterate
for item in ss{
  print(item)
}




//DICTIONARY
var dict : [String:Int] = ["Shreya":22,"Renu":30]
print("\nInitial dict:", dict)

// Insert / Update
dict["Priya"] = 18
dict["Renu"] = 29
print("After insert/update = \(dict)")
// dict.updateValue(29, forKey: "Renu") // returns old value

// Access
print("Shreya's age = \(dict["Shreya"] ?? -1)")
print("Alex's age = \(dict["Alex"] ?? -1)")

// Remove
let removed_val = dict.removeValue(forKey: "Priya")
print("Removed Priya:", removed_val ?? -1 , "dict now:", dict)

// Keys & Values
print("Keys = \(dict.keys)")
print("Values = \(Array(dict.values))")


// Iterate
for (name, age) in dict {
  print("\(name) -> \(age)")
}




//STRING

var str = "Hello"
print("\nString:", str)
var str1 = "shreya"
str.append(str1)

str += str1 + "heheh"

print("After append:", str)

print("Count of chars:", str.count)

let name = "Café"
print(name.count)

for ch in str {
    print("char:", ch)
}

print("Starts with 'He'? : ", str.hasPrefix("He"))

let text = "Café"

// accessing characters
let start = text.startIndex
let end = text.endIndex


let thirdIndex = text.index(start, offsetBy: 3)
print(text[thirdIndex])

var s = "Hi Shreya"
if let ind = s.firstIndex(of: "e") {
  let pos = s.distance(from: s.startIndex, to: ind)
  print(pos)
}
else {
  print("character not present")
}
 
