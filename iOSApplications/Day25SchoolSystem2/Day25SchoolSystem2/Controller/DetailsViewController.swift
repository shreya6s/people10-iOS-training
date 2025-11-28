import UIKit

class DetailsViewController: UIViewController {

    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var addButton: UIButton!

    var students: [Student] = []
    var teachers: [Teacher] = []

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "People List"
        
        fetchData()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        fetchData()
    }

    // MARK: - Fetch Data
    func fetchData() {
        students = CoreDataManager.shared.fetchStudents()
        teachers = CoreDataManager.shared.fetchTeachers()

        tableView.reloadData()
    }

    // MARK: - Add Button
    @IBAction func addButtonTapped(_ sender: UIButton) {
        let vc = AddPersonViewController(nibName: "AddPersonViewController", bundle: nil)
        vc.modalPresentationStyle = .fullScreen
        present(vc, animated: true)
    }
}


// MARK: - TableView DataSource
extension DetailsViewController: UITableViewDataSource {

    func numberOfSections(in tableView: UITableView) -> Int {
        return 2  // Students, Teachers
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if section == 0 {
            return students.count
        } else {
            return teachers.count
        }
    }

    // Header Titles
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        return section == 0 ? "Students" : "Teachers"
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = UITableViewCell(style: .subtitle, reuseIdentifier: "Cell")
        
        if indexPath.section == 0 {
            let student = students[indexPath.row]
            cell.textLabel?.text = student.person?.name ?? "No Name"
            cell.detailTextLabel?.text = "Roll No.: \(student.rollNo ?? "0")"
        } else {
            let teacher = teachers[indexPath.row]
            cell.textLabel?.text = teacher.person?.name ?? "No Name"
            cell.detailTextLabel?.text = "Emp ID: \(teacher.empID ?? "-")"
        }

        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {

        let personVC = PersonViewController(nibName: "PersonViewController", bundle: nil)

        if indexPath.section == 0 {
            let selectedStudent = students[indexPath.row]
            personVC.student = selectedStudent
        } else {
            let selectedTeacher = teachers[indexPath.row]
            personVC.teacher = selectedTeacher
        }

        navigationController?.pushViewController(personVC, animated: true)
    }
}


// MARK: - TableView Delegate
extension DetailsViewController: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView,
                   trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath)
    -> UISwipeActionsConfiguration? {
        
        // EDIT Action
        let editAction = UIContextualAction(style: .normal, title: "Edit") { _, _, completion in
            
            let vc = AddPersonViewController(nibName: "AddPersonViewController", bundle: nil)
            
            if indexPath.section == 0 {
                vc.editingStudent = self.students[indexPath.row]
            } else {
                vc.editingTeacher = self.teachers[indexPath.row]
            }
            
            vc.modalPresentationStyle = .fullScreen
            self.present(vc, animated: true)
            completion(true)
        }
        
        editAction.backgroundColor = .systemBlue
        
        // DELETE Action
        let deleteAction = UIContextualAction(style: .destructive, title: "Delete") { _, _, completion in
            
            if indexPath.section == 0 {
                let student = self.students[indexPath.row]
                CoreDataManager.shared.deleteStudent(student)
            } else {
                let teacher = self.teachers[indexPath.row]
                CoreDataManager.shared.deleteTeacher(teacher)
            }
            
            self.fetchData()
            completion(true)
        }
        
        return UISwipeActionsConfiguration(actions: [deleteAction, editAction])
    }

}
