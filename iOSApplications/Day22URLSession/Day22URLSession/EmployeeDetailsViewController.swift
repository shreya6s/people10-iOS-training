import UIKit

class EmployeeDetailsViewController: UIViewController {

    @IBOutlet weak var idLabel: UILabel!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var ageLabel: UILabel!
    @IBOutlet weak var salaryLabel: UILabel!
    
    var employeeDetails: Employee? = nil
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if let employeeDetails = employeeDetails {
            idLabel.text = "\(employeeDetails.id)"
            nameLabel.text = employeeDetails.employee_name
            ageLabel.text = "\(employeeDetails.employee_age)"
            salaryLabel.text = "\(employeeDetails.employee_salary)"
        }
    }

}
