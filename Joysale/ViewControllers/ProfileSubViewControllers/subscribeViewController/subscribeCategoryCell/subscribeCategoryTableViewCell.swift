//
//  subscribeCategoryTableViewCell.swift
//  Joysale
//
//  Created by HTS-Air on 08/02/24.
//

import UIKit

class subscribeCategoryTableViewCell: UITableViewCell {
    
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var unSubscribeBtn: UIButton!
    @IBOutlet weak var categoryImg: UIImageView!


    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
