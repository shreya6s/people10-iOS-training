import Foundation

class PDFDownloader {

    static let shared = PDFDownloader()
    private init() {}

    func downloadPDF(from urlString: String, completion: @escaping (Result<URL, Error>) -> Void) {

        guard let url = URL(string: urlString) else {
            completion(.failure(NSError(domain: "Invalid URL", code: 0)))
            return
        }

        let task = URLSession.shared.downloadTask(with: url) { tempURL, response, error in

            if let error = error {
                completion(.failure(error))
                return
            }

            guard let tempURL = tempURL else {
                completion(.failure(NSError(domain: "File not found", code: 0)))
                return
            }

            do {
                // Save to Documents folder as "downloaded.pdf"
                let docs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
                let destination = docs.appendingPathComponent("downloaded.pdf")

                // If file exists, remove and re-save
                if FileManager.default.fileExists(atPath: destination.path) {
                    try FileManager.default.removeItem(at: destination)
                }

                try FileManager.default.moveItem(at: tempURL, to: destination)

                completion(.success(destination))

            } catch {
                completion(.failure(error))
            }
        }

        task.resume()
    }
}
