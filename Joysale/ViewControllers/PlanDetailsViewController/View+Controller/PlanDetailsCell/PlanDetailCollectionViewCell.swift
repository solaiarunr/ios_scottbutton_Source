//
//  PlanDetailCollectionViewCell.swift
//  Joysale
//
//  Created by HTS-Air on 02/02/24.
//

import UIKit

class PlanDetailCollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var PlanCostTitlLbl: UILabel!
    @IBOutlet weak var PayBtn: UIButton!
    @IBOutlet weak var DurationDaysLbl: UILabel!
    @IBOutlet weak var DurationLbl: UILabel!
    @IBOutlet weak var PostCountLbl: UILabel!
    @IBOutlet weak var NumOfPostLbl: UILabel!
    @IBOutlet weak var PlanDetailLbl: UILabel!
    @IBOutlet weak var PlanCostLbl: UILabel!
    @IBOutlet weak var PlanValidityLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    @IBAction func PayBtn_Act(_ sender: Any) {
        
    }
    
}
