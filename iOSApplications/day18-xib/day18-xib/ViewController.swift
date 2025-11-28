//
//  ViewController.swift
//  day18-xib
//

import UIKit

// MARK: - Model
struct Contact {
    let name: String
    let phone: String
    let imageName: String
}

class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {

    @IBOutlet var tableView: UITableView!

    // Original contacts list
    var contacts: [Contact] = [
        Contact(name: "Alice", phone: "9876543210", imageName: "person1"),
        Contact(name: "A Bob", phone: "9123456789", imageName: "person2"),
        Contact(name: "Aleena", phone: "9988776655", imageName: "person3"),
        Contact(name: "Erica", phone: "9000011111", imageName: "person4"),
        Contact(name: "Ethan", phone: "9087654321", imageName: "person5"),
        Contact(name: "Fiona", phone: "9345678901", imageName: "person6"),
        Contact(name: "George", phone: "9765432109", imageName: "person7"),
        Contact(name: "Hannah", phone: "9898989898", imageName: "person8"),
        Contact(name: "Ian", phone: "9012345678", imageName: "person9"),
        Contact(name: "Julia", phone: "9678901234", imageName: "person10"),
        Contact(name: "Kevin", phone: "9823456789", imageName: "person11"),
        Contact(name: "Laura", phone: "9789012345", imageName: "person12"),
        Contact(name: "Mike", phone: "9900112233", imageName: "person13"),
        Contact(name: "Nina", phone: "9556677889", imageName: "person14"),
        Contact(name: "Oscar", phone: "9001122334", imageName: "person15"),
        Contact(name: "Paula", phone: "9112233445", imageName: "person16"),
        Contact(name: "Quinn", phone: "9223344556", imageName: "person17"),
        Contact(name: "Riley", phone: "9334455667", imageName: "person18"),
        Contact(name: "Sophia", phone: "9445566778", imageName: "person19")
    ]

    // MARK: - Sectioned Data
    var contactsDict = [String: [Contact]]()
    var sectionTitles = [String]()

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Contacts"

        // Register XIB
        let nib = UINib(nibName: "ContactsTableViewCell", bundle: nil)
        tableView.register(nib, forCellReuseIdentifier: "ContactsTableViewCell")

        tableView.delegate = self
        tableView.dataSource = self

        groupContactsByInitial()
    }

    // MARK: - Group Contacts by First Letter
    func groupContactsByInitial() {
        for contact in contacts {
            let firstLetter = String(contact.name.prefix(1)).uppercased()

            if contactsDict[firstLetter] == nil {
                contactsDict[firstLetter] = []
            }
            contactsDict[firstLetter]?.append(contact)
        }

        // Sort section titles alphabetically
        sectionTitles = contactsDict.keys.sorted()
    }

    // MARK: - Section Count
    func numberOfSections(in tableView: UITableView) -> Int {
        return sectionTitles.count
    }

    // MARK: - Section Title
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        return sectionTitles[section]
    }

    // MARK: - Rows per Section
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        let key = sectionTitles[section]
        return contactsDict[key]?.count ?? 0
    }

    // MARK: - Cell for Row
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(withIdentifier: "ContactsTableViewCell", for: indexPath) as! ContactsTableViewCell
        
        let key = sectionTitles[indexPath.section]
        let contact = contactsDict[key]![indexPath.row]

        cell.contactImage?.image = UIImage(named: contact.imageName) ?? UIImage(named: "default")
        cell.nameLabel?.text = contact.name
        cell.phoneLabel?.text = contact.phone

        return cell
    }

    // MARK: - Did Select Row → Push Details Screen
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {

        let key = sectionTitles[indexPath.section]
        let selectedContact = contactsDict[key]![indexPath.row]

        let detailVC = ContactDetailsViewController(nibName: "ContactDetailsViewController", bundle: nil)
        detailVC.contact = selectedContact

        navigationController?.pushViewController(detailVC, animated: true)
    }
}
