//Create an array of names and print how many names it has.
var arr = ["Shreya", "Renu", "Rose", "Alex"]
print("The number of names in the array : \(arr.count)")

//Check if Empty
arr.removeAll()
if arr.isEmpty {
    print("ARRAY IS EMPTY")
} else {
    print("ARRAY IS NOT EMPTY")
}

//Find if It Contains
let colors = ["red", "blue", "pink", "green"]
if colors.contains("pink") {
    print("Array contains pink")
} else {
    print("Array does not contain pink")
}

//First and Last Element
var nums = [10, 20, 30, 40, 50]
print(nums)
print("FIRST ELEMENT = \(nums.first!)")
print("LAST ELEMENT = \(nums.last!)")

//Reverse a String
var s = String("Shreya".reversed())
print(s)

//Remove Duplicates
nums = [1, 2, 2, 3, 1, 4]
var noDuplicates = Set(nums)
print(noDuplicates)

//Count Vowels
s = "bEautiful"
var vowels: [Character] = ["a","e","i","o","u"]
var count = 0
for a in s.lowercased() {
    if vowels.contains(a) {
        count+=1
    }
}

print("Count of vowels in '\(s)' = \(count)")

