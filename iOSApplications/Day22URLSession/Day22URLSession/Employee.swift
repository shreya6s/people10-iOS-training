import Foundation

nonisolated struct EmployeeResponse: Codable {
    let status: String
    let data: [Employee]
}

struct Employee: Codable {
    let id: Int
    let employee_name: String
    let employee_salary: String
    let employee_age: String
    let profile_image: String?
}
