import UIKit

class CravingCell: UICollectionViewCell {

    let label: UILabel = {
        let lb = UILabel()
        lb.font = UIFont.systemFont(ofSize: 16)
        lb.textAlignment = .center
        lb.translatesAutoresizingMaskIntoConstraints = false
        return lb
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        contentView.layer.cornerRadius = 20
        contentView.layer.borderWidth = 1
        contentView.layer.borderColor = UIColor.white.cgColor
        contentView.backgroundColor = .clear
        contentView.addSubview(label)
        NSLayoutConstraint.activate([
            label.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10),
            label.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -10),
            label.leftAnchor.constraint(equalTo: contentView.leftAnchor, constant: 15),
            label.rightAnchor.constraint(equalTo: contentView.rightAnchor, constant: -15)
        ])
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    func configure(text: String, selected: Bool) {
        label.text = text
        if selected {
            contentView.backgroundColor = .white
            label.textColor = .black
        } else {
            contentView.backgroundColor = .clear
            label.textColor = .white
        }
    }
}
