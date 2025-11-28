//
//  NotesViewController.swift
//  Day21-File-UserDeafults-Notification
//
//  Created by Shreya Sunil on 15/11/25.
//

import UIKit

var notes: [Note] = []

class NotesViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {
    
    @IBOutlet weak var tableView: UITableView!

    override func viewDidLoad() {
        super.viewDidLoad()
        
        loadNotes()
        
        NotificationCenter.default.addObserver(self,
            selector: #selector(reloadNotes),
            name: Notification.Name("notesUpdated"),
            object: nil)

    }
    
    
    @objc func reloadNotes() {
        loadNotes()        // load updated notes from UserDefaults
        DispatchQueue.main.async() {
            self.tableView.reloadData()
        }
    }

    
    func loadNotes() {
        if let data = UserDefaults.standard.data(forKey: "notesList") {
            notes = (try? JSONDecoder().decode([Note].self, from: data)) ?? []
        }
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return notes.count
    }
    
    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(withIdentifier: "NoteCell", for: indexPath)
        cell.textLabel?.text = notes[indexPath.row].text
        return cell
    }
    
    @IBAction func addNewNoteButtonTapped(_ sender: Any) {
        // Create a brand new note
        let newNote = Note(
            id: notes.count,
            text: "",
            date: Date()
        )
        
        // Add to array
        notes.append(newNote)
        saveNotes()

        // Perform segue AND pass the index of the new note
        performSegue(withIdentifier: "addNote", sender: notes.count - 1)
    }
    
    func saveNotes() {
        if let data = try? JSONEncoder().encode(notes) {
            UserDefaults.standard.set(data, forKey: "notesList")
        }
    }
    
    

    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        let detailVC = segue.destination as! NoteDetailViewController

        if segue.identifier == "addNote" {
            if let newIndex = sender as? Int {
                detailVC.note = notes[newIndex]
                detailVC.noteIndex = newIndex
            }
        }

        if segue.identifier == "showNoteDetail" {
            if let indexPath = tableView.indexPathForSelectedRow {
                detailVC.note = notes[indexPath.row]
                detailVC.noteIndex = indexPath.row
            }
        }
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        loadNotes()
        tableView.reloadData()
    }

}
