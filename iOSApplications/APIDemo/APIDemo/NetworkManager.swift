import Alamofire

enum NetworkError: Error {
    case invalidResponse
    case dataDecodingError
    
    //TODO: Add description function
    func errorDescription() -> String {
        switch self {
        case .invalidResponse: return "Invalid response from server."
        case .dataDecodingError: return "Failed to decode data."
        }
    }
}

class NetworkManager {
    
    static let shared = NetworkManager()  // Singleton
    private init() {}
    
    func fetchUsers(completion: @escaping (Result<[User], NetworkError>) -> Void) {
        let url = "https://jsonplaceholder.typicode.com/users"
        
        AF.request(url).responseData { response in
            switch response.result {
            case .success(let data):
                do {
                    let decoder = JSONDecoder()
                    let users = try decoder.decode([User].self, from: data)
                    completion(.success(users))
                } catch {
                    completion(.failure(.dataDecodingError))
                }
            case .failure(_):
                completion(.failure(.invalidResponse))
            }
        }
    }
}


