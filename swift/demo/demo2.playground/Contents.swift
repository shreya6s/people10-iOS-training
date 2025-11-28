// Movie Rating System (Protocols + Structs + Enums + Optionals + Functions)

import Foundation

protocol Rateable {
    mutating func rate(_ score: Double) throws
}

enum ratingError: Error {
    case invalidScore
}

struct Movie: Rateable {
    var name: String
    var ratings: [Double] = []
    var averageRating: Double {
        guard !ratings.isEmpty else { return 0 }
        return ratings.reduce(0, +) / Double(ratings.count)
    }
    
    mutating func rate(_ score: Double) throws {
        guard score >= 0 && score <= 10 else {
            throw ratingError.invalidScore
        }
        print("Rated the \(name): \(score)")
        ratings.append(score)
    }
    
    func displayRating() {
        print("Average rating of \(name): \(averageRating)")
    }
}

var movies = [
    Movie(name: "Inception"),
    Movie(name: "The Matrix"),
    Movie(name: "Interstellar")
]

do {
    try movies[0].rate(9.9)
    try movies[0].rate(8)
    movies[0].displayRating()
    
    
    try movies[1].rate(5.0)
    try movies[1].rate(7)
    movies[1].displayRating()
    
    try movies[2].rate(3.0)
    try movies[2].rate(2.5)
    movies[2].displayRating()
    
    //Function to find the top rated movie
    
    func topRatedMovie(from movies: [Movie]) -> Movie? {
        return movies.max { $0.averageRating < $1.averageRating }
    }
    
    var topMovie: Movie? = topRatedMovie(from: movies)
    print("Top Movie: \(topMovie?.name ?? "None")")
    topMovie?.displayRating()
    
}
catch ratingError.invalidScore {
   print("Error: Invalid score")
}
  
