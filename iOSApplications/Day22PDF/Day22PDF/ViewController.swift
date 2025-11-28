import UIKit

class ViewController: UIViewController {


    var docController: UIDocumentInteractionController?

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .white

        // Download PDF
        downloadExamplePDF()
    }

    func downloadExamplePDF() {

        let pdfURL = "https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf"
//        let pdfURL = "https://example.com/file.pdf"

        PDFDownloader.shared.downloadPDF(from: pdfURL) { result in
            switch result {
            case .success(let fileURL):
                print("PDF saved at:", fileURL.path)

                // Verify file exists
                print("Exists:", FileManager.default.fileExists(atPath: fileURL.path))

                DispatchQueue.main.async {
                    self.openPDF(at: fileURL)
                }

            case .failure(let error):
                print("PDF download error:", error.localizedDescription)
            }
        }
    }

    // To preview pdf
    func openPDF(at url: URL) {
        let doc = UIDocumentInteractionController(url: url)
        doc.delegate = self
        self.docController = doc

        doc.presentPreview(animated: true)
    }
}

extension ViewController: UIDocumentInteractionControllerDelegate {

    func documentInteractionControllerViewControllerForPreview(_ controller: UIDocumentInteractionController) -> UIViewController {
        return self
    }
}




//import UIKit
//import UniformTypeIdentifiers
//
//class ViewController: UIViewController {
//
//    // Keep a reference to the session & task to get progress callbacks
//    private var session: URLSession!
//    private var uploadTask: URLSessionUploadTask?
//
//    override func viewDidLoad() {
//        super.viewDidLoad()
//
//        // Create session with delegate to receive progress
//        let config = URLSessionConfiguration.default
//        session = URLSession(configuration: config, delegate: self, delegateQueue: nil)
//    }
//    
//    
//
//    @IBAction func pickAndUploadPDF(_ sender: Any) {
//        // Present document picker to choose PDF
//        let picker = UIDocumentPickerViewController(forOpeningContentTypes: [UTType.pdf])
//        picker.delegate = self
//        picker.allowsMultipleSelection = false
//        present(picker, animated: true)
//    }
//
//    // Upload using file URL (multipart)
//    func uploadPDFFile(at fileURL: URL) {
//        // Replace with your real upload endpoint
//        guard let uploadURL = URL(string: "https://httpbin.org/post") else { return }
//        var request = URLRequest(url: uploadURL)
//        request.httpMethod = "POST"
//
//        // Generate boundary for multipart/form-data
//        let boundary = "Boundary-\(UUID().uuidString)"
//        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
//
//        // You can stream the multipart by creating a temporary file or build the preamble and epilogue and use file concatenation.
//        // Simpler approach: build a temporary multipart file by concatenating header + file + footer, then upload that temp file.
//        // We'll create a temp file for multipart body to avoid huge memory usage.
//
//        do {
//            // Create temp file URL
//            let tempDir = FileManager.default.temporaryDirectory
//            let multipartURL = tempDir.appendingPathComponent("upload-multipart-\(UUID().uuidString).tmp")
//
//            // Build header and footer as Data
//            var header = Data()
//            header.append("--\(boundary)\r\n".data(using: .utf8)!)
//            header.append("Content-Disposition: form-data; name=\"file\"; filename=\"\(fileURL.lastPathComponent)\"\r\n".data(using: .utf8)!)
//            header.append("Content-Type: application/pdf\r\n\r\n".data(using: .utf8)!)
//
//            let footer = "\r\n--\(boundary)--\r\n".data(using: .utf8)!
//
//            // Write header, then append file, then append footer to multipartURL
//            try header.write(to: multipartURL, options: .atomic)
//            // Append the file bytes
//            let fileHandle = try FileHandle(forWritingTo: multipartURL)
//            defer { try? fileHandle.close() }
//            try fileHandle.seekToEnd()
//            let fileData = try Data(contentsOf: fileURL)
//            try fileHandle.write(contentsOf: fileData)
//            try fileHandle.write(contentsOf: footer)
//
//            // Now upload the multipart file
//            uploadTask = session.uploadTask(with: request, fromFile: multipartURL)
//            uploadTask?.resume()
//
//        } catch {
//            print("Error preparing multipart file:", error)
//        }
//    }
//}
//
//// MARK: - UIDocumentPickerDelegate
//extension ViewController: UIDocumentPickerDelegate {
//    func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
//        guard let fileURL = urls.first else { return }
//        // Security: start accessing the file if it is external
//        let needsStop = fileURL.startAccessingSecurityScopedResource()
//        uploadPDFFile(at: fileURL)
//        if needsStop { fileURL.stopAccessingSecurityScopedResource() }
//    }
//}
//
//// MARK: - URLSessionTaskDelegate for progress and completion
//extension ViewController: URLSessionTaskDelegate, URLSessionDataDelegate {
//
//    // Progress callback for upload
//    func urlSession(_ session: URLSession, task: URLSessionTask, didSendBodyData bytesSent: Int64,
//                    totalBytesSent: Int64, totalBytesExpectedToSend: Int64) {
//        let progress = Double(totalBytesSent) / Double(totalBytesExpectedToSend)
//        DispatchQueue.main.async {
//            print(String(format: "Upload progress: %.1f%%", progress * 100))
//            // update UI progress bar if you have one
//        }
//    }
//
//    // Response handling (server reply). Using data delegate to capture server response body.
//    func urlSession(_ session: URLSession, dataTask: URLSessionDataTask, didReceive data: Data) {
//        // collect server response here if needed
//        if let string = String(data: data, encoding: .utf8) {
//            print("Server response:", string)
//        }
//    }
//
//    func urlSession(_ session: URLSession, task: URLSessionTask, didCompleteWithError error: Error?) {
//        DispatchQueue.main.async {
//            if let error = error {
//                print("Upload failed:", error.localizedDescription)
//            } else {
//                print("Upload finished successfully")
//            }
//        }
//    }
//}
