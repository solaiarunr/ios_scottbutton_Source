//
//  CustomerTableViewCell.swift
//  Joysale_Swift
//
//  Created by MAC pro 2.9Ghz on 18/12/20.
//  Copyright © 2020 Hitasoft. All rights reserved.
//

import UIKit

class SoldOutTableViewCell: UITableViewCell {

    @IBOutlet weak var customerImageView: UIImageView!
     @IBOutlet weak var customerFullNameLbl: UILabel!
    @IBOutlet weak var customerNameLabel: UILabel!
    
    @IBOutlet weak var checkIconImage: UIImageView!
    var viewModel = ItemDetailsViewModel()

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        
    }
    func loadData(soldToData: SoldToResultModel, index: Int) {
 
        self.customerNameLabel.text = soldToData.userName
        self.customerFullNameLbl.text = soldToData.fullName
        self.customerImageView.sd_setImage(with: URL(string: soldToData.userImage), placeholderImage: nil , completed: nil)
        self.checkIconImage.isHidden = true
      }
    
}
