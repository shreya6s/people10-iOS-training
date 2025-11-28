import UIKit
import CoreData

class ViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {

    @IBOutlet weak var tableView: UITableView!

    var notes: [NoteEntity] = []

    let context = (UIApplication.shared.delegate as! AppDelegate)
        .persistentContainer.viewContext

    override func viewDidLoad() {
        super.viewDidLoad()
        
        fetchNotes()
    }

    // MARK: - Fetch
    func fetchNotes() {
        do {
            notes = try context.fetch(NoteEntity.fetchRequest())
            tableView.reloadData()
        } catch {
            print("Failed to fetch notes: \(error)")
        }
    }

    // MARK: - Save (Create)
    @IBAction func addNewNote(_ sender: Any) {
        let newNote = NoteEntity(context: context)
        newNote.text = "New Note \(notes.count + 1)"
        newNote.date = Date()

        saveContext()
        fetchNotes()
    }

    // MARK: - Update
    func updateNote(_ note: NoteEntity, newText: String) {
        note.text = newText
        saveContext()
        fetchNotes()
    }

    // MARK: - Delete
    func deleteNote(_ note: NoteEntity) {
        context.delete(note)
        saveContext()
        fetchNotes()
    }

    // MARK: - Save to Core Data
    func saveContext() {
        do {
            try context.save()
        } catch {
            print("Error saving: \(error)")
        }
    }

    // MARK: - TableView
    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        return notes.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        let note = notes[indexPath.row]

        cell.textLabel?.text = note.text
        return cell
    }

    // Swipe to delete
    func tableView(_ tableView: UITableView,
                   commit editingStyle: UITableViewCell.EditingStyle,
                   forRowAt indexPath: IndexPath) {

        if editingStyle == .delete {
            deleteNote(notes[indexPath.row])
        }
    }
}
