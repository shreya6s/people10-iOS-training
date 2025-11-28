import UIKit

class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {

    
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var tableViewHeight: NSLayoutConstraint!
    
    // 50 sample student names
    let students = [
        "Aarav", "Diya", "Kabir", "Riya", "Ishaan",
        "Mia", "Aditi", "Reyansh", "Saanvi", "Vivaan",
        "Anaya", "Aryan", "Kiara", "Kavya", "Atharv",
        "Advika", "Rohan", "Avni", "Neha", "Vihan",
        "Ira", "Samar", "Meera", "Krish", "Tara",
        "Anvi", "Manav", "Ritika", "Dev", "Myra",
        "Ansh", "Aisha", "Veer", "Rachit", "Naina",
        "Ishita", "Hriday", "Gauri", "Karan", "Sanya",
        "Arjun", "Trisha", "Laksh", "Diya Sharma", "Aarohi",
        "Soham", "Riya Patel", "Varun", "Priya", "Aman"
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        tableView.delegate = self
        tableView.dataSource = self
    }
    
    // adjust height dynamically
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        tableView.layoutIfNeeded() // Make sures contentSize is up-to-date
        tableViewHeight.constant = tableView.contentSize.height
    }
    
    // MARK: - TableView Methods
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return students.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath)
        cell.textLabel?.text = students[indexPath.row]
        return cell
    }
}

//TODO: Make the label and button stick to top and bottom. Embed vc into nav controller and show label as nav bar title


//class UserManager {
//    static let shared = UserManager()   // ✅ Single shared instance
//    
//    private init() {}                   // Prevents creating new instances
//    
//    var username: String?
//    var userID: Int?
//}



//class DetailViewController: UIViewController {
//    var dataPublisher = PassthroughSubject<String, Never>()
//}
//
//detailVC.dataPublisher
//    .sink { data in
//        print("Received: \(data)")
//    }
//    .store(in: &cancellables)
