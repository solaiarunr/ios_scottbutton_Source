//
//  CharityTableViewCell.swift
//  Joysale
//
//  Created by HTS-Air on 08/02/24.
//

import UIKit

class CharityTableViewCell: UITableViewCell {

    
    @IBOutlet weak var Charityimg: UIImageView!
    @IBOutlet weak var CharityTitleLbl: UILabel!
    @IBOutlet weak var CharityContentLbl: UILabel!
    @IBOutlet weak var CharityTimeLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
