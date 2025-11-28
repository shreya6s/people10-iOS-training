import UIKit

class PersonViewController: UIViewController {

    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var ageLabel: UILabel!
    @IBOutlet weak var genderLabel: UILabel!
    @IBOutlet weak var extraTitleLabel: UILabel!   // “Roll No.” or “Emp ID”
    @IBOutlet weak var extraValueLabel: UILabel!
    @IBOutlet weak var headingLabel: UILabel!

    var student: Student?
    var teacher: Teacher?

    override func viewDidLoad() {
        super.viewDidLoad()
        loadDetails()
    }

    private func loadDetails() {

        if let student = student {

            headingLabel.text = "Student Details"
            nameLabel.text = student.person?.name ?? "-"
            ageLabel.text = "\(student.person?.age ?? 0)"
            genderLabel.text = student.person?.gender ?? "-"
            extraTitleLabel.text = "Roll No."
            extraValueLabel.text = student.rollNo ?? "-"

            return
        }

        if let teacher = teacher {

            headingLabel.text = "Teacher Details"
            nameLabel.text = teacher.person?.name ?? "-"
            ageLabel.text = "\(teacher.person?.age ?? 0)"
            genderLabel.text = teacher.person?.gender ?? "-"
            extraTitleLabel.text = "Emp ID"
            extraValueLabel.text = teacher.empID ?? "-"

            return
        }
    }

}
