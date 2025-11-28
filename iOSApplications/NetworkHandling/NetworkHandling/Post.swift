import Foundation

nonisolated struct Post: Codable, Sendable {
    let userId: Int
    let id: Int
    let title: String
    let body: String
}
