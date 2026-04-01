//
//  SubscribeCategoryCell.swift
//  Joysale
//
//  Created by HTS-Air on 01/02/24.
//

import UIKit

class SubscribeCategoryCell: UITableViewCell {

    @IBOutlet weak var TitleLbl: UILabel!
    @IBOutlet weak var BottomLine: UILabel!
    @IBOutlet weak var SelectionImg: UIImageView!
    @IBOutlet weak var SelectBtn: UIButton!

    @IBOutlet weak var LeftAlignment: NSLayoutConstraint!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        self.SelectionImg.isHidden = true
        self.SelectBtn.isHidden = true

    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
