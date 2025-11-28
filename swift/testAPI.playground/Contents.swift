import Foundation

struct EmployeeResponse: Codable {
    let status: String
    let data: [Employee]
}

struct Employee: Codable {
    let id: Int
    let employee_name: String
    let employee_salary: String
    let employee_age: String
    let profile_image: String
}

func test() {
    let urlString = "https://dummy.restapiexample.com/api/v1/employees"
    guard let url = URL(string: urlString) else {
        print("Error1: Invalid URL")
        return
    }
    
    let task = URLSession.shared.dataTask(with: url) { data, response, error in
        
        if let error = error {
            print("Network error:", error.localizedDescription)
            return
        }
        
        if let httpResponse = response as? HTTPURLResponse {
            print("HTTP Status code:", httpResponse.statusCode)
        }
        
        guard let data = data else {
            print("Error3: No data received")
            return
        }
        
        do {
            let decoder = JSONDecoder()
            let response = try decoder.decode(EmployeeResponse.self, from: data)
            print("Succeeded, total employees:", response.data.count)
        } catch {
            print("Decoding error:", error)
        }
    }
    
    task.resume()
}

test()

