//
//  CustomerViewController.swift
//  Joysale_Swift
//
//  Created by MAC pro 2.9Ghz on 18/12/20.
//  Copyright © 2020 Hitasoft. All rights reserved.
//

import UIKit

 
class SoldOutViewController: UIViewController,UITableViewDelegate,UITableViewDataSource {
    
    var viewModel = ItemDetailsViewModel()
    let delegate = UIApplication.shared.delegate as! AppDelegate
    let refreshControl = UIRefreshControl()
    var itemId = ""
    var selectedTag: Int!
    var viewModel1 = ItemDetailsViewModel()
    var itemDetails: ItemModel?
    var itemStatus = ""
    
    @IBOutlet weak var noneOfAboveBtn: UIButton!
    @IBOutlet weak var soldOutBtn: UIButton!
    @IBOutlet weak var tableView: UITableView!
    
    @IBOutlet weak var noItemDesLabel: UILabel!
    @IBOutlet weak var noItemTitleLabel: UILabel!
    @IBOutlet weak var noItemStackView: UIStackView!
    var refreshSold: ((_ sold: String) -> Void)?
    override func viewDidLoad() {
        super.viewDidLoad()
        self.view.addSubview(indicatorView)
    }
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.isNavigationBarHidden = false
        NotificationCenter.default.addObserver(self, selector: #selector(self.barButtonAction(_:)), name: Notification.Name("BarButtonAction"), object: nil)
        self.configUI()
    }
    
    func configUI(){
        self.noItemStackView.isHidden = true
        self.navigationController?.customRightBarButtonView(title: "", fColor: "whitecolor", fontName: UIFont(name: APP_FONT_REGULAR, size: 14), imageName: "detail_back", isLeft: true, vc: self, transparantView: false)
        self.navigationController?.customNavigationBarView(title: "Sold_To", fColor: "whitecolor",fontName: UIFont(name: APP_FONT_REGULAR, size: 20),vc: self)
        
        self.soldOutBtn.config(color: UIColor(named: "whitecolor"), font: UIFont(name: APP_FONT_REGULAR, size: 16), align: .center, title: "sold_out")
        self.soldOutBtn.backgroundColor = UIColor(named: "AppThemeColor")
        self.soldOutBtn.cornerMiniumRadius()
        self.noItemTitleLabel.config(color: UIColor(named: "AppTextColor"), font: UIFont(name: APP_FONT_REGULAR, size: 15), align: .center, text: "sorry")
        
        self.noItemDesLabel.config(color: UIColor(named: "SecondaryTextColor"), font: UIFont(name: APP_FONT_REGULAR, size: 14), align: .center, text: "User not found")
        self.noneOfAboveBtn.config(color: UIColor(named: "AppThemeColor"), font: UIFont(name: APP_FONT_REGULAR, size: 16), align: .center, title: "none_of_above")
        self.noneOfAboveBtn.layer.borderColor = UIColor(named: "AppThemeColor")?.cgColor
        self.noneOfAboveBtn.layer.borderWidth = 1
        self.noneOfAboveBtn.cornerMiniumRadius()
        self.tableView.sectionHeaderHeight = 0
        self.tableView.register(UINib(nibName: "SoldOutTableViewCell", bundle: nil), forCellReuseIdentifier: "SoldOutTableViewCell")
        
        self.soldToData()
        
    }
    func soldToData(){
        Utility.shared.startAnimation(viewController: self)
        self.viewModel.getSoldToAddon(user_id:(UserDefaultModule.shared.getUserData()?.user_id ?? "") , item_id: self.itemId, onSuccess: { (success) in
            print(self.viewModel.soldToModel?.result.first?.userId ?? "")
            if self.viewModel.soldToModel?.result.first?.userId != nil{
                self.tableView.reloadData()
            }
            else {
                self.noItemStackView.isHidden = false
            }
            Utility.shared.stopAnimation(viewController: self)
        }) { (failure) in
            Utility.shared.stopAnimation(viewController: self)
        }
    }
    override func viewWillDisappear(_ animated: Bool) {
//        self.navigationController?.isNavigationBarHidden = true
        NotificationCenter.default.removeObserver(self, name: Notification.Name("BarButtonAction"), object: nil)
    }
    @objc func barButtonAction(_ notification: Notification) {
        print(notification)
        if let isLeft = notification.userInfo?["isLeft"] as? Int {
            print(isLeft)
            self.refreshSold!("onsale")

            self.navigationController?.popViewController(animated: true)
        }
    }
    @IBAction func noneOfAboveAct(_ sender: UIButton) {
        
//        if (self.viewModel.soldToModel?.result.count != 0){
        Utility.shared.startAnimation(viewController: self)
            self.viewModel.soldItemAct(value: "1", item_id: self.itemId, onSuccess: { (success) in
                self.itemDetails?.itemStatus = self.itemDetails?.itemStatus ?? "" == "sold" ? "onsale" : "sold"
                if self.itemDetails?.itemStatus ?? "" == "onsale" {
                    self.itemDetails?.promotionType = "Normal"
                }
                if success {
                    self.refreshSold!("sold")
                }
                self.navigationController?.popViewController(animated: true)
                //self.configUI()
                Utility.shared.stopAnimation(viewController: self)
            }) { (failure) in
                Utility.shared.stopAnimation(viewController: self)
            }
//        }
    }
    @IBAction func soldOutAction(_ sender: UIButton) {
        if self.selectedTag != nil{
            if (self.viewModel.soldToModel?.result.count != 0){
                Utility.shared.startAnimation(viewController: self)
                self.viewModel.soldItemAct(value: "1", item_id: self.itemId,buyer_id:"\(self.selectedTag ?? 0)", onSuccess: { (success) in
                    self.itemDetails?.itemStatus = self.itemDetails?.itemStatus ?? "" == "sold" ? "onsale" : "sold"
                    if self.itemDetails?.itemStatus ?? ""  == "onsale" {
                        self.itemDetails?.promotionType = "Normal"
                    }
                    if success {
                        self.refreshSold!("sold")
                    }
                    self.navigationController?.popViewController(animated: true)
                    //self.configUI()
                    Utility.shared.stopAnimation(viewController: self)
                }) { (failure) in
                    Utility.shared.stopAnimation(viewController: self)
                }
            }
        }
        else{
            let alert = UIAlertController(title: nil, message: getLanguage["Choose_any_customer"] ?? "", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: getLanguage["ok"] ?? "", style: .cancel, handler: nil))
            self.present(alert, animated: true, completion: nil)
        }
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    func numberOfSections(in tableView: UITableView) -> Int {
        if (self.viewModel.soldToModel?.result.count != nil){
            return self.viewModel.soldToModel?.result.count ?? 0
        }else{
            return 0
        }
    }
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        return 3
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "SoldOutTableViewCell") as! SoldOutTableViewCell
        cell.selectionStyle = .none
        cell.customerImageView.cornerViewRadius()
        if  let soldData = self.viewModel.soldToModel?.result[indexPath.section]{
            cell.loadData(soldToData: soldData, index: indexPath.section)
            if let selectedCell = self.selectedTag, selectedCell == (soldData.userId ?? 0) {
                cell.checkIconImage.isHidden = false
            }
            else {
                cell.checkIconImage.isHidden = true
            }
        }
        return cell
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if  let soldData = self.viewModel.soldToModel?.result[indexPath.section]{
            self.selectedTag = soldData.userId ?? 0
            self.tableView.reloadData()
        }
    }
}
