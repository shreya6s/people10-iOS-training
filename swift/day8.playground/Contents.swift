/*1. What are subscripts? Demonstrate Game Leaderboard using subscripts.
Create a struct Leaderboard with a 2D array of scores.
Implement a subscript (level: Int, playerIndex: Int) to access or update a score.
Include a computed property highestScore(level:) to get the max score for a level. */

print("Q1")
struct Leaderboard{
    var scores: [[Int]]

    subscript(level: Int, playerIndex: Int) -> Int {
        get {
            return scores[level][playerIndex]
        }
        set(newValue) {
            scores[level][playerIndex] = newValue
        }
    }

    func highestScore(level: Int) -> Int {
        return scores[level].max() ?? 0
    }
}

var gameLeaderboard = Leaderboard(scores: [
    [50, 70, 90],   // Level 0
    [80, 60, 100],  // Level 1
    [40, 85, 75]    // Level 2
])

print("Score at level 1, player 2 = \(gameLeaderboard[1,2])")
gameLeaderboard[1,2] = 90 // Update
print("Score at level 1, player 2 (after updation)= \(gameLeaderboard[1,2])")

print("Highest Score at level 2 = \(gameLeaderboard.highestScore(level: 2))")

/* 2. Create a struct called Rectangle with:
Stored properties: width and height
Computed property: area
Computed property: perimeter
Lazy property: description (a string that describes width, height, area, and perimeter)
Mutating method: scale(factor:) to scale both width and height
Tasks:
a)Create an instance of Rectangle.
b)Print the description before and after scaling.
c)Change the width and height, and check if description updates (hint: lazy properties are calculated only once).*/

print("Q2")
struct Rectangle {
    var width: Double
    var height: Double
    var area: Double {
        return width * height
    }
    var perimeter: Double {
        return 2 * (width + height)
    }
    lazy var description = setDescription()

    mutating func scale(factor: Double) {
        width *= factor
        height *= factor
    }

    func setDescription() -> String {
        return "The Rectangle's width is \(width)cm, height is \(height)cm, area is \(area), and perimeter is \(perimeter)"
    }
}

var rectangle1 = Rectangle(width: 10, height: 5)
print("Description: ",rectangle1.description)
rectangle1.scale(factor: 2)
print("Width and height after scaling (2): \(rectangle1.width) , \(rectangle1.height)")
print("Description after scaling (Factor 2): ", rectangle1.description)

//Changing width, height
rectangle1.width = 40
rectangle1.height = 25
print("Updating width and height : \(rectangle1.width), \(rectangle1.height)")
print("Description after updating width and height: ", rectangle1.description)
