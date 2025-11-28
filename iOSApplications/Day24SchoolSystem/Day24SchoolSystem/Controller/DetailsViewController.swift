import UIKit

class DetailsViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var addButton: UIButton!
    
    var isStudent: Bool = true
    
    // Data arrays
    var students: [Student] = []
    var teachers: [Teacher] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = isStudent ? "Students" : "Teachers"
        addButton.setTitle(isStudent ? "Add Student" : "Add Teacher", for: .normal)

        fetchData()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        fetchData()      // refresh after adding
    }

    // MARK: Fetch Data
    func fetchData() {
        if isStudent {
            students = CoreDataManager.shared.fetchStudents()
        } else {
            teachers = CoreDataManager.shared.fetchTeachers()
        }
        tableView.reloadData()
    }

    // MARK: TableView Methods
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return isStudent ? students.count : teachers.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = UITableViewCell(style: .subtitle, reuseIdentifier: "Cell")

        if isStudent {
            let student = students[indexPath.row]
            cell.textLabel?.text = student.name
            cell.detailTextLabel?.text = "Roll No: \(student.rollNo ?? "")"
        } else {
            let teacher = teachers[indexPath.row]
            cell.textLabel?.text = teacher.name
            cell.detailTextLabel?.text = "Emp ID: \(teacher.empID ?? "")"
        }

        return cell
    }

    // MARK: Add Button
    @IBAction func addButtonTapped(_ sender: UIButton) {
        let vc = AddPersonViewController(nibName: "AddPersonViewController", bundle: nil)
        vc.isStudent = isStudent
        
        vc.modalPresentationStyle = .fullScreen
        present(vc, animated: true)
    }
    
    // MARK: Delete operation

    func tableView(_ tableView: UITableView,
                   commit editingStyle: UITableViewCell.EditingStyle,
                   forRowAt indexPath: IndexPath) {

        if editingStyle == .delete {

            if isStudent {
                let studentToDelete = students[indexPath.row]
                CoreDataManager.shared.deleteStudent(studentToDelete)
                students.remove(at: indexPath.row)

            } else {
                let teacherToDelete = teachers[indexPath.row]
                CoreDataManager.shared.deleteTeacher(teacherToDelete)
                teachers.remove(at: indexPath.row)
            }

            tableView.deleteRows(at: [indexPath], with: .automatic)
        }
    }


}
