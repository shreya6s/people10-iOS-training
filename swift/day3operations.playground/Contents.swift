// Arithmetic operations
let a = 5
let b = 2

print("\nArithmetic:")
print("a + b =", a + b)
print("a - b =", a - b)
print("a * b =", a * b)
print("a / b =", a / b)
print("a % b =", a % b)

let a1 : Double = 5
let b1 : Double = 2

print("a / b =", a1 / b1)
print("a * b =", a1 * b1)

// Compound assignment

print("\nCompound assignment")
var c = 10
c += a
c *= 2
print("c = \(c)")

// Increment/Decrement
print("Increment")
var i = 0
i += 1
print("i after +1:", i)
print("Decrement")
i -= 1
print("i after -1:", i)


// Logical operations
let t = true
let f = false
print("\nLogical:")
print("t && f =", t && f)
print("t || f =", t || f)
print("!t =", !t)

// Comparison
print("\nComparison:")
print("a > b ? : ", a > b)
print("a == b ? : ", a == b)
print("a != b ? : ", a != b)





//Bitwise Operations
let m: UInt8 = 0b0101  // 5 in decimal
let n: UInt8 = 0b0011  // 3 in decimal

print("\nBitwise:")
print("m & n =", m & n)
print("m | n =", m | n)
print("m ^ n =", m ^ n)
print("~m (bitwise not) =", ~m)




//RANGES

print("\nRanges:")
print("Closed range:")
for j in 1...5 {
  print(j)
}
print("Half open range:")
for j in 0..<3 {
  print(j)
}

let r = 2...5
print("Range contains 3? : ", r.contains(3))

// One sided ranges
let numbers = [10,20,30,40,50,60]
let tail = numbers[2...] // from index 2 to end
print("Tail from index 2:", tail)

let prefix = numbers[..<3] // not including index 3
print("Prefix first three:", Array(prefix))
print(type(of: prefix))
print(type(of: Array(prefix)))
