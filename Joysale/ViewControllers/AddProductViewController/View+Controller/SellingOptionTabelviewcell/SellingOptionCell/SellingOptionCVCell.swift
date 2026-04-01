//
//  SellingOptionCVCell.swift
//  Joysale
//
//  Created by HTS-Air on 30/01/24.
//

import UIKit

class SellingOptionCVCell: UICollectionViewCell {

    @IBOutlet weak var BGView: UIView!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var iBtn: UIImageView!
    var imageTapAction: (() -> Void)?

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    func configure() {
        // Add tap gesture recognizer to the imageView
        let tapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(imageTapped))
        iBtn.isUserInteractionEnabled = true
        iBtn.addGestureRecognizer(tapGestureRecognizer)
    }
    @objc func imageTapped() {
           // Call the imageTapAction closure when the image is tapped
           imageTapAction?()
       }
    override var isSelected: Bool {
            didSet {
                if isSelected {
                    BGView.backgroundColor = UIColor(named: "AppThemeColor") // Set the selected background color
                    titleLbl.textColor = UIColor.white // Set the selected text color
                } else {
                    BGView.backgroundColor = UIColor.white // Set the default background color
                    titleLbl.textColor = UIColor.black // Set the default text color
                }
            }
        }
}
