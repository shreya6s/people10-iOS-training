import UIKit

struct Item {
    let name: String
}

class CollectionViewController: UICollectionViewController {

    let items = (1...30).map { Item(name: "Item \($0)") }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "My Collection"
        collectionView.backgroundColor = .white
    }

    override func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }

    override func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return items.count
    }

    override func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "Cell", for: indexPath) as! MyCollectionViewCell

        cell.titleLabel.text = items[indexPath.item].name
        cell.contentView.backgroundColor = .systemTeal
        cell.contentView.layer.cornerRadius = 12
        return cell
    }
    
}

extension CollectionViewController: UICollectionViewDelegateFlowLayout {
    // set cell size
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 100, height: 100)
    }
}

