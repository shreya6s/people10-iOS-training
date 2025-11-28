import UIKit

class NoteDetailViewController: UIViewController, UITextViewDelegate {
    
    @IBOutlet weak var textView: UITextView!
    @IBOutlet weak var statusLabel: UILabel!
    
    let fileName = "myNote.txt"  // name of the file we’ll save
    let noteSavedNotification = Notification.Name("noteSaved")
    
    var note: Note?
    var noteIndex: Int?

    override func viewDidLoad() {
        super.viewDidLoad()
        
        textView.delegate = self
        textView.becomeFirstResponder()
        
        if let note = note {
            let formatter = DateFormatter()
            formatter.dateFormat = "dd MMM yyyy, hh:mm a"
            textView.text = note.text
            statusLabel.text = "Editing note from \(formatter.string(from: note.date))"
        }
        
        // Observe notification
        NotificationCenter.default.addObserver(self,
                                               selector: #selector(noteSaved(_:)),
                                               name: noteSavedNotification,
                                               object: nil)
    }
    
    
    @IBAction func saveNoteTapped(_ sender: Any) {
        guard let text = textView.text?.trimmingCharacters(in: .whitespacesAndNewlines),
              !text.isEmpty else {
            statusLabel.text = "Please enter some valid text."
            return
        }

        
//        //Save text to file
//        saveToFile(text)
        
        //TODO: Check for empty white-spaces, lines before saving the text
        
//        //Save small info in UserDefaults
//        UserDefaults.standard.set(text, forKey: "lastNote")
        
        //Post notification
        NotificationCenter.default.post(name: Notification.Name("notesUpdated"), object: nil)


        // SAVING TO NOTES ARRAY
        // Load array
        var notes = loadNotes()
        
        if let idx = noteIndex {  // editing existing note
            notes[idx].text = text
            notes[idx].date = Date()
        }

        // Save back
        saveNotes(notes)

        statusLabel.text = "Note updated!"
    }
    
    
    // MARK: - SAVING NOTES
    
    func loadNotes() -> [Note] {
        if let data = UserDefaults.standard.data(forKey: "notesList"),
           let saved = try? JSONDecoder().decode([Note].self, from: data) {
            return saved
        }
        return []
    }

    func saveNotes(_ notes: [Note]) {
        if let encoded = try? JSONEncoder().encode(notes) {
            UserDefaults.standard.set(encoded, forKey: "notesList")
        }
    }

    // MARK: - Notification handling
    
    @objc func noteSaved(_ notification: Notification) {
        if let savedText = notification.object as? String {
            statusLabel.text = "Note saved: \(savedText)"
        }
    }
    
    // Clean up observer when view is destroyed
    deinit {
            NotificationCenter.default.removeObserver(self)
        }
    
    // MARK: - File Handling
    func saveToFile(_ text: String) {
        if let dir = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first {
            let fileURL = dir.appendingPathComponent(fileName)
            do {
                try text.write(to: fileURL, atomically: true, encoding: .utf8)
                print("File saved at \(fileURL.path)")
            } catch {
                print("Error saving file: \(error)")
            }
        }
    }
    
}
