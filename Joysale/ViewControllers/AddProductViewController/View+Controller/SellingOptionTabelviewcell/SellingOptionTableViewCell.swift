//
//  SellingOptionTableViewCell.swift
//  Joysale
//
//  Created by HTS-Air on 30/01/24.
//

import UIKit

protocol SellingOptionDelegate {
    func updateSellingOptionData(searchData: String)
}

class SellingOptionTableViewCell: UITableViewCell,UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {

    @IBOutlet weak var SellingOptiontitle: UILabel!

    let delegate1 = UIApplication.shared.delegate as! AppDelegate

    @IBOutlet weak var SellingOptionCV: UICollectionView!
    var delegate: SellingOptionDelegate?
    var SellingOptionArray = [String]()
//   var SellingOptionArray = ["Giving Away","Fixed Price","Accept Offer","Sell For Charity","Exchange for Item","Wanted Item"]
    let columnLayout = CustomViewFlowLayout()
    var selectedvalue = ""
    var titletype = ""
    var desc = ""
    var type = ["giving_away","fixed_price","acceptoffer","charity","exchange","wanted_item"]
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        self.SellingOptionCV.delegate = self
        self.SellingOptionCV.dataSource = self
        self.SellingOptionCV.register(UINib(nibName: "SellingOptionCVCell", bundle: nil), forCellWithReuseIdentifier: "SellingOptionCVCell")
        SellingOptionCV.collectionViewLayout = columnLayout
//        self.delegate = self
    }
    override var isSelected: Bool {
        didSet {
            if isSelected {
                self.contentView.backgroundColor = UIColor.white
            } else {
                self.contentView.backgroundColor = UIColor.white
            }
        }
    }

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return SellingOptionArray.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "SellingOptionCVCell", for: indexPath) as! SellingOptionCVCell
        
        cell.contentView.layer.borderWidth = 1.0
        cell.contentView.layer.borderColor = UIColor.lightGray.cgColor
        cell.contentView.layer.cornerRadius = 5.0 // Adjust the corner radius as needed
        cell.contentView.layer.masksToBounds = true
        cell.BGView.backgroundColor = UIColor.white
        cell.titleLbl.textColor = UIColor.black
        cell.titleLbl.textAlignment = .center
        cell.titleLbl.text = self.SellingOptionArray[indexPath.item]
        cell.configure()
        cell.imageTapAction = {
            self.handleImageTap(at: indexPath)
        }
        if cell.titleLbl.text == selectedvalue  {
            cell.BGView.backgroundColor = UIColor(named: "AppThemeColor")
            cell.titleLbl.textColor = UIColor.white
        }
        return cell
    }
    
    func handleImageTap(at indexPath: IndexPath) {
        ADMIN_VIEW_MODEL.getsellingDetails(type: self.type[indexPath.item], onSuccess: { (success) in
            let pageObj = HelpViewController()
            pageObj.isFromHelp = true
            pageObj.viewType = ADMIN_VIEW_MODEL.aboutItemModel?.result.title ?? ""
            pageObj.titletype = ADMIN_VIEW_MODEL.aboutItemModel?.result.title ?? ""
            pageObj.desc = ADMIN_VIEW_MODEL.aboutItemModel?.result.description ?? ""
            pageObj.aboutsell = true
            self.delegate1.navigationController.pushViewController(pageObj, animated: true)
        }) { (failure) in
            
        }
    }

   
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let text = SellingOptionArray[indexPath.item]
        
        let font = UIFont.systemFont(ofSize: 11.0) // Adjust the font size as needed
        
        let boundingRect = NSString(string: text).boundingRect(with: CGSize(width: CGFloat.greatestFiniteMagnitude, height: CGFloat.greatestFiniteMagnitude),options: NSStringDrawingOptions.usesLineFragmentOrigin,attributes: [NSAttributedString.Key.font: font],context: nil)
        
        let cellWidth = ceil(boundingRect.width) + 16.0 // Add some padding
        let cellHeight = SellingOptionCV.frame.size.height
        columnLayout.estimatedItemSize = CGSize(width: cellWidth, height: cellHeight - 80)
        return CGSize(width: cellWidth, height: cellHeight - 80)
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 8.0 // Adjust the spacing as needed
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        // Assuming collectionView is your UICollectionView instance
        if let selectedIndexPaths = collectionView.indexPathsForSelectedItems {
            for indexPath in selectedIndexPaths {
                if let cell = collectionView.cellForItem(at: indexPath) as? SellingOptionCVCell {
                    // Access the titleLbl and retrieve the text
                    let selectedText = cell.titleLbl.text ?? ""
                    self.selectedvalue = selectedText
                    print("Selected cell at section \(indexPath.section) and item \(indexPath.item) with text: \(selectedText)")
                    self.delegate!.updateSellingOptionData(searchData: selectedvalue)
                    self.SellingOptionCV.reloadData()

                }
            }
        }

    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
class CustomViewFlowLayout: UICollectionViewFlowLayout {
    let cellSpacing: CGFloat = 10

    override func layoutAttributesForElements(in rect: CGRect) -> [UICollectionViewLayoutAttributes]? {
        self.minimumLineSpacing = 10.0
        self.sectionInset = UIEdgeInsets(top: 12.0, left: 16.0, bottom: 0.0, right: 16.0)
        let attributes = super.layoutAttributesForElements(in: rect)

        var leftMargin = sectionInset.left
        var maxY: CGFloat = -1.0
        attributes?.forEach { layoutAttribute in
            if layoutAttribute.frame.origin.y >= maxY {
                leftMargin = sectionInset.left
            }
            layoutAttribute.frame.origin.x = leftMargin
            leftMargin += layoutAttribute.frame.width + cellSpacing
            maxY = max(layoutAttribute.frame.maxY, maxY)
        }
        return attributes
    }
}
