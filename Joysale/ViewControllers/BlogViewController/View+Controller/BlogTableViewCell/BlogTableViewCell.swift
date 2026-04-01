//
//  BlogTableViewCell.swift
//  Joysale
//
//  Created by HTS-Air on 08/02/24.
//

import UIKit

class BlogTableViewCell: UITableViewCell {

    @IBOutlet weak var Blogimg: UIImageView!
    @IBOutlet weak var BlogTitleLbl: UILabel!
    @IBOutlet weak var BlogContentLbl: UILabel!
    @IBOutlet weak var BlogTimeLbl: UILabel!
    @IBOutlet weak var ViewCountLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
