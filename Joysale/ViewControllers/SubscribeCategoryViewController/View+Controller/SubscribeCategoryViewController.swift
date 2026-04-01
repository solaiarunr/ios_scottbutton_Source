//
//  SubscribeCategoryViewController.swift
//  Joysale
//
//  Created by HTS-Air on 31/01/24.
//

import UIKit

class SubscribeCategoryViewController: UIViewController,UITableViewDelegate,UITableViewDataSource {
    
    @IBOutlet weak var TitleLbl: UILabel!
    @IBOutlet weak var DescLbl: UILabel!
    @IBOutlet weak var CloseBtn: UIButton!
    @IBOutlet weak var SubscribeBtn: UIButton!
    @IBOutlet weak var SubscriberTableView: UITableView!
    @IBOutlet weak var nodataLbl: UILabel!
    @IBOutlet weak var tickImg: UIImageView!
    @IBOutlet weak var allCategoryBtn: UIButton!
    @IBOutlet weak var allCategoryview: UIView!
    
    var viewModel = SubscribereViewModel()
    
    var categorydata: [Int] = []
    var selectedRows: [Int] = []
    var selectedTags: [Int] = []
    var CategoryDetails = CategoryDetailsModel()
    var subCategory = [SubcategoryModel]()
    let dummyArray = NSMutableArray()

    override func viewDidLoad() {
        super.viewDidLoad()
        self.SubscriberTableView.register(UINib(nibName: "SubscribeCategoryCell", bundle: nil), forCellReuseIdentifier: "SubscribeCategoryCell")
        self.navigationController?.isNavigationBarHidden = true
        self.SubscriberTableView.dataSource = self
        self.SubscriberTableView.delegate = self
        self.CloseBtn.setTitle("", for: .normal)
        self.getcategory()
        
        let category = (viewModel.subresultModel?.result.category.count ?? 0)
        for i in 0...category {
            let category = viewModel.subresultModel?.result.category
            self.dummyArray.add(category?[i].categoryId! ?? 0)
            if category?[i].subcategory.count ?? 0 > 0 {
                for j in 0...(category?[i].subcategory.count ?? 0) {
                    self.dummyArray.add(category?[i].subcategory[j].subId! ?? 0)
                }
            }
        }
        print("the all category : \(dummyArray)")
        self.tickImg.isHidden = true
        // Do any additional setup after loading the view.
    }
    
    func getcategory() {
        self.viewModel.getCategoryData(category_type: "unsubscribed", onSuccess: { (success) in
            print(success)
            if self.viewModel.subresultModel?.status == "true" {
                self.nodataLbl.isHidden = true
                self.SubscriberTableView.reloadData()
            }else{
                self.SubscriberTableView.isHidden = true
                self.allCategoryview.isHidden = true
                self.nodataLbl.isHidden = false
            }
        }) { (failure) in

        }
    }
    @IBAction func allCategoryBtn_Act(_ sender: Any) {
        tickImg.isHidden = !tickImg.isHidden
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.subresultModel?.result.category[section].subcategory.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "SubscribeCategoryCell") as! SubscribeCategoryCell
        let category = viewModel.subresultModel?.result.category[indexPath.section].subcategory[indexPath.row]
        cell.TitleLbl.text = (category?.subName ?? "")
        cell.SelectionImg.isHidden = true
        cell.LeftAlignment.constant = 35
        cell.TitleLbl.textColor = UIColor.black
        let section = indexPath.section
        let row = indexPath.row
        
        // Check if the row is selected for the current section
        if selectedRows.contains(category?.subId ?? 0) {
            cell.SelectionImg.isHidden = false
        } else {
            cell.SelectionImg.isHidden = true
        }
        if #available(iOS 13.0, *) {
            cell.BottomLine.backgroundColor =  UIColor.systemGray6
        } else {
            // Fallback on earlier versions
        }
        /*[indexPath.section][indexPath.item]*/
        return cell
    }
    
    
    
    
    
    func numberOfSections(in tableView: UITableView) -> Int {
        if self.viewModel.subresultModel?.status == "true" {
            return viewModel.subresultModel?.result.category.count ?? 0
        }else{
            return 0
        }
    }
    
    // MARK: - UITableViewDelegate
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 45
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let headerView = tableView.dequeueReusableCell(withIdentifier: "SubscribeCategoryCell") as! SubscribeCategoryCell
        headerView.SelectBtn.isHidden = false
        headerView.SelectBtn.addTarget(self, action: #selector(self.selectBtn_Act(_:)), for: .touchUpInside)
        headerView.SelectBtn.tag = section
        let category = viewModel.subresultModel?.result.category[section]
        if selectedTags.contains(category?.categoryId ?? 0) {
            headerView.SelectionImg.isHidden = false
        } else {
            headerView.SelectionImg.isHidden = true
        }
       
        headerView.TitleLbl.text = (category?.categoryName ?? "")
        headerView.TitleLbl.textColor = UIColor(named: "AppThemeColor")
        headerView.LeftAlignment.constant = 15
        return headerView
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 45
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        

        let category = viewModel.subresultModel?.result.category[indexPath.section].subcategory[indexPath.row]
        // Save the selected row for the current section
        if let index = selectedRows.firstIndex(of: category?.subId ?? 0) {
                // Value already exists, remove it
                selectedRows.remove(at: index)
            } else {
                // Value doesn't exist, add it
                selectedRows.append(category?.subId ?? 0)
            }
        self.SubscriberTableView.reloadData()
        print("Selected Tags: \(selectedRows)")

        //        if let cell = tableView.cellForRow(at: indexPath) as? SubscribeCategoryCell {
        //            cell.SelectionImg.isHidden = false
        //        }
    }
    @objc func selectBtn_Act(_ sender: UIButton) {
        let tag = sender.tag
        let category = viewModel.subresultModel?.result.category[tag]
        // Check if the button's tag is already selected
        if selectedTags.contains(category?.categoryId ?? 0) {
            // If selected, deselect it
            if let index = selectedTags.firstIndex(of: category?.categoryId ?? 0) {
                selectedTags.remove(at: index)
            }
        } else {
            // If not selected, add it to the selected tags
            selectedTags.append(category?.categoryId ?? 0)
        }
        
        // Print the selected tags
        self.SubscriberTableView.reloadData()
        print("Selected Tags: \(selectedTags)")
    }
    
    @IBAction func Close_Act(_ sender: Any) {
        
        self.dismiss(animated: true, completion: nil)
    }
    
    
    @IBAction func Subscribe_Act(_ sender: Any) {
        
        self.SubscribeFunction(category: self.selectedTags+self.selectedRows)
    }
    func showAlert(message: String) {
        let alert = UIAlertController(title: "Alert", message: message, preferredStyle: .alert)
        let okAction = UIAlertAction(title: "OK", style: .default, handler: nil)
        alert.addAction(okAction)
        present(alert, animated: true, completion: nil)
    }
    func SubscribeFunction(category: [Int]) {
        // Your function implementation
        print("category: \(category)")
        if tickImg.isHidden == true {
            self.categorydata = category
        }else{
            self.categorydata = [0]+category
        }
        if self.categorydata.count == 0 {
            showAlert(message: "please select a category")
        }else{
            self.viewModel.SubscribeCategory(category: self.categorydata, user_id: (UserDefaultModule.shared.getUserData()?.user_id ?? ""), onSuccess: { (success) in
                print(success)
                UIApplication.shared.keyWindow?.rootViewController?.view.makeToast(getLanguage["Subscribed Sucessfully"])
                self.getcategory()
                self.dismiss(animated: true, completion: nil)
            }) { (failure) in
                
            }
        }
    }
    
}
