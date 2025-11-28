
import UIKit

class ViewController: UIViewController, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {

    @IBOutlet weak var collectionView: UICollectionView!
    
    let items = (1...30).map { Item(name: "Item \($0)") }

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Collection Inside VC"
        collectionView.dataSource = self
        collectionView.delegate = self
    }

    // MARK: - DataSource
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return items.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "Cell", for: indexPath) as! MyCollectionViewCell
        cell.titleLabel.text = items[indexPath.item].name
        cell.contentView.layer.cornerRadius = 10
        cell.titleLabel.textAlignment = .center
        cell.titleLabel.textColor = .white
        cell.contentView.backgroundColor = .systemTeal
        return cell
    }

    // MARK: - Layout (make cells bigger)
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        // Each cell width is half of the collection width minus spacing
        let width = (collectionView.frame.width / 2) - 15
        return CGSize(width: width, height: 120)
    }
}
