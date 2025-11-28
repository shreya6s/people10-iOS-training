import UIKit

class ViewController: UIViewController, UITableViewDataSource {

    var users: [User] = []
    let tableView = UITableView()

    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupTableView()
        loadUsers()
    }

    func setupTableView() {
        tableView.frame = view.bounds
        tableView.dataSource = self
        view.addSubview(tableView)
        
        let nib = UINib(nibName: "PersonTableViewCell", bundle: nil)
        tableView.register(nib, forCellReuseIdentifier: "PersonTableViewCell")
    }

    func loadUsers() {
        NetworkManager.shared.fetchUsers { result in
            switch result {
            case .success(let users):
                self.users = users
                DispatchQueue.main.async {
                    self.tableView.reloadData()
                }
                
                // Print in console
                for user in users {
                    print("Name: \(user.name), Email: \(user.email)")
                }
            case .failure(let error):
                print("Error fetching users: \(error.errorDescription())")
                
                // TODO: Show alert with title error and text as error description
                let alert = UIAlertController(title: "Error",
                                                  message: error.errorDescription(),
                                                  preferredStyle: .alert)
                    alert.addAction(UIAlertAction(title: "OK", style: .default))
                    DispatchQueue.main.async {
                        self.present(alert, animated: true)
                    }
            }
        }
    }

    // MARK: - UITableViewDataSource
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return users.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        guard let cell = tableView.dequeueReusableCell(withIdentifier: "PersonTableViewCell", for: indexPath) as? PersonTableViewCell else {
            // Fallback to default cell if something goes wrong
            return UITableViewCell()
        }
        
        let user = users[indexPath.row]
        cell.nameLabel.text = user.name
        cell.emailLabel.text = user.email
        
        return cell
    }
}
