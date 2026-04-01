//
//  SubscribeViewController.swift
//  Joysale
//
//  Created by HTS-Air on 08/02/24.
//

import UIKit

class SubscribeViewController: UIViewController {

    @IBOutlet weak var bottomLoader: UIActivityIndicatorView!
    @IBOutlet weak var noItemDesLabel: UILabel!
    @IBOutlet weak var noItemTitleLabel: UILabel!
    @IBOutlet weak var noItemStackView: UIStackView!

    @IBOutlet weak var tableView: UITableView!

    var viewModel = SubscribereViewModel()

    private let refreshControl = UIRefreshControl()
    // Own User Follwed IDS
    let delegate = UIApplication.shared.delegate as! AppDelegate

    override func viewDidLoad() {
        super.viewDidLoad()
//        self.configUI()
        // Do any additional setup after loading the view.
    }
    override func viewWillAppear(_ animated: Bool) {
        self.view.endEditing(true)
        self.configUI()
    }
    func configUI() {
        self.noItemStackView.isHidden = true
        self.noItemTitleLabel.config(color: UIColor(named: "AppTextColor"), font: UIFont(name: APP_FONT_REGULAR, size: 15), align: .center, text: "sorry")
    
        self.noItemDesLabel.config(color: UIColor(named: "SecondaryTextColor"), font: UIFont(name: APP_FONT_REGULAR, size: 14), align: .center, text: "not_subscribed_yet")

        self.tableView.register(UINib(nibName: "subscribeCategoryTableViewCell", bundle: nil), forCellReuseIdentifier: "subscribeCategoryTableViewCell")
        
        self.tableView.sectionHeaderHeight = UITableView.automaticDimension
        self.tableView.estimatedSectionHeaderHeight = 50
        if #available(iOS 10.0, *) {
            self.tableView.refreshControl = refreshControl
        } else {
            self.tableView.addSubview(refreshControl)
        }
        self.refreshControl.addTarget(self, action: #selector(self.refreshAct), for: .valueChanged)
        self.tableView.delegate = self
        self.tableView.dataSource = self
        self.loadData()

    }
    @objc func refreshAct() {
        
        self.tableView.reloadData()
        self.loadData()
    }

    func loadData() {
        self.refreshControl.beginRefreshing()
        self.viewModel.getCategoryData(category_type: "subscribed", onSuccess: { (success) in
            print(success)
            if self.viewModel.subresultModel?.status == "true" {
                self.noItemStackView.isHidden = true
                self.tableView.reloadData()
            }else{
                self.tableView.isHidden = true
                self.noItemStackView.isHidden = false
            }
            self.bottomLoader.stopAnimating()
            self.refreshControl.endRefreshing()
        }) { (failure) in
            self.noItemStackView.isHidden = false
            self.bottomLoader.stopAnimating()
            self.refreshControl.endRefreshing()
            self.tableView.reloadData()
        }
    }
}
extension SubscribeViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    func numberOfSections(in tableView: UITableView) -> Int {
        if self.viewModel.subresultModel?.status == "true" {
            return self.viewModel.subresultModel?.result.category.count ?? 0
        }else{
            return 0
        }
    }
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 8
    }
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        return 0
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 60 // Set the height of each cell to 60 points
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "subscribeCategoryTableViewCell") as! subscribeCategoryTableViewCell
        cell.titleLbl.text = self.viewModel.subresultModel?.result.category[indexPath.section].categoryName
        cell.categoryImg.sd_setImage(with: URL(string: self.viewModel.subresultModel?.result.category[indexPath.section].categoryImg ?? ""), placeholderImage: #imageLiteral(resourceName: "applogo") , completed: nil)
        cell.unSubscribeBtn.addTarget(self, action: #selector(unSubscribeBtnAct(_:)), for: .touchUpInside)
        cell.unSubscribeBtn.tag = indexPath.section

        return cell
    }
   
    @objc func unSubscribeBtnAct(_ sender: UIButton) {
        
        self.UnsubscribeFunction(category: "\(self.viewModel.subresultModel?.result.category[sender.tag].categoryId ?? 0)")
    }
    
    func UnsubscribeFunction(category: String) {
        // Your function implementation
        print("category: \(category)")
        self.viewModel.UnsubscribeCategory(category: category, user_id: (UserDefaultModule.shared.getUserData()?.user_id ?? ""), onSuccess: { (success) in
            print(success)
            UIApplication.shared.keyWindow?.rootViewController?.view.makeToast(getLanguage["Unsubscribed Sucessfully"])
            self.loadData()
        }) { (failure) in

        }
    }
}
