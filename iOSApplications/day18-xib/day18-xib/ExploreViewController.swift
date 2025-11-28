//
//  ExploreViewController.swift
//  day18-xib
//

import UIKit

class ExploreViewController: UIViewController,
                             UICollectionViewDelegate,
                             UICollectionViewDataSource,
                             UICollectionViewDelegateFlowLayout,
                             UITableViewDelegate,
                             UITableViewDataSource {

    // MARK: - Outlets
    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var contentView: UIView!

    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var tableView: UITableView!

    @IBOutlet weak var collectionViewHeight: NSLayoutConstraint!
    @IBOutlet weak var tableViewHeight: NSLayoutConstraint!

    // MARK: - Data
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

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Explore"

        // Register custom XIB cells
        collectionView.register(
            UINib(nibName: "ContactsCollectionViewCell", bundle: nil),
            forCellWithReuseIdentifier: "ContactsCollectionViewCell"
        )

        tableView.register(
            UINib(nibName: "ContactsTableViewCell", bundle: nil),
            forCellReuseIdentifier: "ContactsTableViewCell"
        )

        // Disable scrolling because scrollView is used
        collectionView.isScrollEnabled = false
        tableView.isScrollEnabled = false
    }

    // MARK: - Dynamic Heights
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
//
//        collectionView.layoutIfNeeded()
//        tableView.layoutIfNeeded()

        collectionViewHeight.constant =
            collectionView.collectionViewLayout.collectionViewContentSize.height

        tableViewHeight.constant = tableView.contentSize.height
    }

//    // MARK: - CollectionView Sizing
//    func collectionView(_ collectionView: UICollectionView,
//                        layout collectionViewLayout: UICollectionViewLayout,
//                        sizeForItemAt indexPath: IndexPath) -> CGSize {
//
//        let itemsPerRow: CGFloat = 4
//        let spacing: CGFloat = 8
//
//        let totalSpacing = (itemsPerRow - 1) * spacing
//        let width = (collectionView.bounds.width - totalSpacing) / itemsPerRow
//
//        return CGSize(width: width, height: width + 35)
//    }

    // MARK: - CollectionView DataSource
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }

    func collectionView(_ collectionView: UICollectionView,
                        numberOfItemsInSection section: Int) -> Int {
        return contacts.count
    }

    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {

        let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: "ContactsCollectionViewCell",
            for: indexPath
        ) as! ContactsCollectionViewCell

        let contact = contacts[indexPath.row]
        cell.imageView.image = UIImage(named: contact.imageName) ?? UIImage(named: "default")
        cell.nameLabel.text = contact.name

        return cell
    }

    // MARK: - CollectionView Tap
    func collectionView(_ collectionView: UICollectionView,
                        didSelectItemAt indexPath: IndexPath) {

        let selected = contacts[indexPath.row]
        let vc = ContactDetailsViewController(nibName: "ContactDetailsViewController", bundle: nil)
        vc.contact = selected
        navigationController?.pushViewController(vc, animated: true)
    }

    // MARK: - TableView DataSource
    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        return contacts.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(
            withIdentifier: "ContactsTableViewCell",
            for: indexPath
        ) as! ContactsTableViewCell

        let contact = contacts[indexPath.row]
        cell.contactImage?.image = UIImage(named: contact.imageName)
        cell.nameLabel.text = contact.name
        cell.phoneLabel.text = contact.phone

        return cell
    }

    // MARK: - TableView Tap
    func tableView(_ tableView: UITableView,
                   didSelectRowAt indexPath: IndexPath) {

        let selected = contacts[indexPath.row]
        let vc = ContactDetailsViewController(nibName: "ContactDetailsViewController", bundle: nil)
        vc.contact = selected
        navigationController?.pushViewController(vc, animated: true)
    }
}
