import UIKit

class CravingViewController: UIViewController {

    let cravings = [
        "Breakfast", "Burgers", "Shawerma",
        "Chicken", "Pizza", "Coffee",
        "Sandwiches", "Arabic", "Dessert",
        "Mexican", "Asian", "Sushi",
        "Healthy", "Indian", "Salad",
        "Seafood", "Smoothies", "Soup","Breakfast", "Burgers", "Shawerma",
        "Chicken", "Pizza", "Coffee",
        "Sandwiches", "Arabic", "Dessert",
        "Mexican", "Asian", "Sushi",
        "Healthy", "Indian", "Salad",
        "Seafood", "Smoothies", "Soup"
    ]

    var selectedItems: [IndexPath] = []

    lazy var collectionView: UICollectionView = {
        let layout = LeftAlignedCollectionViewFlowLayout()
        layout.minimumLineSpacing = 12
        layout.minimumInteritemSpacing = 10
        layout.estimatedItemSize = UICollectionViewFlowLayout.automaticSize
        
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.translatesAutoresizingMaskIntoConstraints = false
        cv.register(CravingCell.self, forCellWithReuseIdentifier: "CravingCell")
        cv.delegate = self
        cv.dataSource = self
        cv.backgroundColor = .clear
        return cv
    }()

    let titleLabel: UILabel = {
        let lb = UILabel()
        lb.text = "Hungry?"
        lb.font = UIFont.boldSystemFont(ofSize: 30)
        lb.textColor = .white
        lb.translatesAutoresizingMaskIntoConstraints = false
        lb.textAlignment = .center
        return lb
    }()

    let subLabel: UILabel = {
        let lb = UILabel()
        lb.text = "Pick at least 1 Craving"
        lb.font = UIFont.systemFont(ofSize: 16)
        lb.textColor = .white
        lb.translatesAutoresizingMaskIntoConstraints = false
        lb.textAlignment = .center
        return lb
    }()

    let continueBtn: UIButton = {
        let btn = UIButton(type: .system)
        btn.setTitle("Let’s Bite!", for: .normal)
        btn.backgroundColor = .white
        btn.setTitleColor(.black, for: .normal)
        btn.layer.cornerRadius = 25
        btn.translatesAutoresizingMaskIntoConstraints = false
        return btn
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(red: 1, green: 0.3, blue: 0.3, alpha: 1)

        setupUI()
    }

    func setupUI() {
        view.addSubview(titleLabel)
        view.addSubview(subLabel)
        view.addSubview(collectionView)
        view.addSubview(continueBtn)

        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),

            subLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            subLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),

            collectionView.topAnchor.constraint(equalTo: subLabel.bottomAnchor, constant: 30),
            collectionView.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 20),
            collectionView.rightAnchor.constraint(equalTo: view.rightAnchor, constant: -20),
            collectionView.bottomAnchor.constraint(equalTo: continueBtn.topAnchor, constant: -20),

            continueBtn.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -30),
            continueBtn.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            continueBtn.widthAnchor.constraint(equalToConstant: 200),
            continueBtn.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
}




extension CravingViewController: UICollectionViewDelegate, UICollectionViewDataSource {

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return cravings.count
    }

    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {

        let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: "CravingCell", for: indexPath
        ) as! CravingCell
        
        let isSelected = selectedItems.contains(indexPath)
        cell.configure(text: cravings[indexPath.item], selected: isSelected)
        
        return cell
    }

    func collectionView(_ collectionView: UICollectionView,
                        didSelectItemAt indexPath: IndexPath) {
        
        if selectedItems.contains(indexPath) {
            selectedItems.removeAll { $0 == indexPath }
        } else {
            selectedItems.append(indexPath)
        }
        
        collectionView.reloadItems(at: [indexPath])
    }
}



class LeftAlignedCollectionViewFlowLayout: UICollectionViewFlowLayout {
    override func layoutAttributesForElements(in rect: CGRect) -> [UICollectionViewLayoutAttributes]? {
        let attributes = super.layoutAttributesForElements(in: rect)

        var leftMargin = sectionInset.left
        var maxY: CGFloat = -1.0

        attributes?.forEach { layoutAttribute in
            if layoutAttribute.frame.origin.y >= maxY {
                leftMargin = sectionInset.left
            }

            layoutAttribute.frame.origin.x = leftMargin

            leftMargin += layoutAttribute.frame.width + minimumInteritemSpacing
            maxY = max(layoutAttribute.frame.maxY, maxY)
        }

        return attributes
    }
}
