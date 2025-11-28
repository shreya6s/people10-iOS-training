import Foundation

class NetworkManager {
    
    static let shared = NetworkManager() // Singleton
    private init() {}
    
    func fetchEmployees(completion: @escaping (Result<[Employee], Error>) -> Void) {
        let urlString = "https://dummy.restapiexample.com/api/v1/employees"
        guard let url = URL(string: urlString) else {
            completion(.failure(NSError(domain: "Invalid URL", code: 0)))
            return
        }
        
        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            
            // Network error
            if let error = error {
                completion(.failure(error))
                return
            }
            
            // Invalid response
            guard let httpResponse = response as? HTTPURLResponse else {
                completion(.failure(NSError(domain: "Invalid HTTP response", code: 0)))
                return
            }
            
            // Not OK (200)
            if httpResponse.statusCode != 200 {
                let raw = String(data: data ?? Data(), encoding: .utf8) ?? "No response"
                print("Server Error \(httpResponse.statusCode):\n\(raw)")
                
                completion(.failure(NSError(
                    domain: "HTTP Error",
                    code: httpResponse.statusCode,
                    userInfo: [NSLocalizedDescriptionKey: raw]
                )))
                return
            }
            
            // No data
            guard let data = data else {
                completion(.failure(NSError(domain: "No data received", code: 0)))
                return
            }
            
            // Parsing JSON
            // Add delay so the server doesn't break
            DispatchQueue.global().asyncAfter(deadline: .now() + 0.2) {
                do {
                    let decoder = JSONDecoder()
                    let response = try decoder.decode(EmployeeResponse.self, from: data)
                    completion(.success(response.data))
                } catch {
                    print("JSON Decode Error:", error)
                    let raw = String(data: data, encoding: .utf8) ?? ""
                    print("Received (raw):", raw)
                    completion(.failure(error))
                }
            }
        }
        
        task.resume()
    }
}
