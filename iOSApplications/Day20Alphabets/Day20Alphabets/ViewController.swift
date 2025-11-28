import UIKit

class ViewController: UIViewController, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var filterButton: UIButton!
    
    let allLetters = (65...90).map { String(UnicodeScalar($0)!) } // ["A","B"... "Z"]
    
    let vowels = ["A", "E", "I", "O", "U"]
    
    var currentLetters: [String] = []
    var showingVowels = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        currentLetters = allLetters
    }
    
    // MARK: - CollectionView DataSource
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return currentLetters.count
    }

    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {

        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "AlphabetCell", for: indexPath) as! AlphabetCell

        cell.letterLabel.text = currentLetters[indexPath.row]

        return cell

    }

    
    // MARK: - Cell Size
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 60, height: 60)
    }

    // MARK: - Filter Action
    @IBAction func filterButtonTapped(_ sender: UIButton) {
        showingVowels.toggle()
        
        if showingVowels {
            currentLetters = vowels
            filterButton.setTitle("Show All", for: .normal)
        } else {
            currentLetters = allLetters
            filterButton.setTitle("Show Vowels", for: .normal)
        }
        
        collectionView.reloadData()
    }
}
