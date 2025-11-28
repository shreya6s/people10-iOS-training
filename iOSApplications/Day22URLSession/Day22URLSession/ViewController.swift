import UIKit

class ViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {

    @IBOutlet weak var tableView: UITableView!
    
    var employees: [Employee] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Employees"
        
        let nib = UINib(nibName: "EmployeeTableViewCell", bundle: nil)
        tableView.register(nib, forCellReuseIdentifier: "EmployeeTableViewCell")
        
        loadEmployees()
    }
    
    func loadEmployees() {
        NetworkManager.shared.fetchEmployees { [weak self] result in
            switch result {
            case .success(let employees):
                self?.employees = employees
                DispatchQueue.main.async {
                    self?.tableView.reloadData()
                }
            case .failure(let error):
                print("Error fetching employees: \(error.localizedDescription)")
                let alert = UIAlertController(title: "Error",
                                              message: error.localizedDescription,
                                              preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "OK", style: .default))
                DispatchQueue.main.async {
                    self?.present(alert, animated: true)
                }
            }
        }
    }
    
    // MARK: - TableView DataSource
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return employees.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(withIdentifier: "EmployeeTableViewCell", for: indexPath) as! EmployeeTableViewCell
        let emp = employees[indexPath.row]
        
        cell.idLabel.text = "\(emp.id)"
        cell.nameLabel.text = emp.employee_name
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let selectedEmployee = employees[indexPath.row]
        
        // Load the XIB-based ViewController
        let detailVC = EmployeeDetailsViewController(nibName: "EmployeeDetailsViewController", bundle: nil)
        detailVC.employeeDetails = selectedEmployee
        
        navigationController?.pushViewController(detailVC, animated: true)
    }

}

