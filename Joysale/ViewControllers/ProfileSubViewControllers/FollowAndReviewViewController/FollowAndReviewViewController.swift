//
//  FollowAndReviewViewController.swift
//  Joysale_Swift
//
//  Created by Hitasoft on 11/07/20.
//  Copyright © 2020 Hitasoft. All rights reserved.
//

import UIKit
import DropDown

class FollowAndReviewViewController: UIViewController {

    @IBOutlet weak var bottomLoader: UIActivityIndicatorView!
    @IBOutlet weak var noItemDesLabel: UILabel!
    @IBOutlet weak var noItemTitleLabel: UILabel!
    @IBOutlet weak var noItemStackView: UIStackView!
    @IBOutlet weak var reviewView: UIView!
    @IBOutlet weak var reviewBtn: UIButton!

    @IBOutlet weak var tableView: UITableView!
    var viewModel = ProfileViewModel()
    var userId = ""
    var theselectedvalue = ""
    let dropDown = DropDown()
    var followersListArray = [FollowerResultModel]()
    var follwingListArray = [FollowerResultModel]()
    var reviewListArray = [ReviewResultModel]()
    var notificationArray = [NotificationResultModel]()

    var offset = 0
    var isFound = true
    private let refreshControl = UIRefreshControl()
    // Own User Follwed IDS
    var follwedArray = [String]()
    let delegate = UIApplication.shared.delegate as! AppDelegate

    override func viewDidLoad() {
        super.viewDidLoad()
       
//        self.configUI()
        // Do any additional setup after loading the view.
    }
    override func viewWillAppear(_ animated: Bool) {
        self.configUI()
    }
    
    @IBAction func review_type_Act(_ sender: UIButton) {
        self.view.endEditing(true)
        if sender.tag == 0 {
            dropDown.anchorView = self.reviewBtn
            dropDown.bottomOffset = CGPoint(x: 0, y:(dropDown.anchorView?.plainView.bounds.height)!)
            dropDown.width = self.reviewBtn.frame.width + 25
            dropDown.semanticContentAttribute = .unspecified
            dropDown.dataSource = ["Pending", "Recived"]
            dropDown.selectionAction = { [unowned self] (index: Int, item: String) in
//                ADD_EDIT_ITEM_MODEL.country_id = "\(ADMIN_VIEW_MODEL.productBeforeModel?.result.country[index].countryId ?? 0)"
                self.theselectedvalue = "\(item)"
                self.reviewBtn.setTitle(self.theselectedvalue, for: .normal)
                self.loadData()
                self.tableView.reloadData()
            }
            dropDown.show()
        }
        else {
            dropDown.hide()
        }
    }
    func configUI() {
        self.reviewBtn.isUserInteractionEnabled = true
        self.noItemStackView.isHidden = true
        self.noItemTitleLabel.config(color: UIColor(named: "AppTextColor"), font: UIFont(name: APP_FONT_REGULAR, size: 15), align: .center, text: "sorry")
        var descString = self.view.tag == 2 ? "noFollowers" : self.view.tag == 3 ? "noFollowing" : "noreviewyet"
        if userId != UserDefaultModule.shared.getUserData()?.user_id ?? "" && self.view.tag == 3{
            descString = "other_user_no_following"
        }
        self.noItemDesLabel.config(color: UIColor(named: "SecondaryTextColor"), font: UIFont(name: APP_FONT_REGULAR, size: 14), align: .center, text: descString)

        self.tableView.register(UINib(nibName: "FollowAndReviewTableCell", bundle: nil), forCellReuseIdentifier: "FollowAndReviewTableCell")
        self.tableView.register(UINib(nibName: "NotificationTableViewCell", bundle: nil), forCellReuseIdentifier: "NotificationTableViewCell")
        self.tableView.sectionHeaderHeight = UITableView.automaticDimension
        self.tableView.estimatedSectionHeaderHeight = 50
        if #available(iOS 10.0, *) {
            self.tableView.refreshControl = refreshControl
        } else {
            self.tableView.addSubview(refreshControl)
        }
        self.refreshControl.addTarget(self, action: #selector(self.refreshAct), for: .valueChanged)
        self.offset = 0
        self.isFound = true
        self.loadData()

    }
    @objc func refreshAct() {
        self.offset = 0
        self.isFound = true
        self.followersListArray.removeAll()
        self.follwingListArray.removeAll()
        self.reviewListArray.removeAll()
        self.tableView.reloadData()
        self.loadData()
    }
    func loadData() {
        let group = DispatchGroup()
        self.refreshControl.beginRefreshing()
        if self.view.tag == 2 {
            group.enter()
            self.reviewView.isHidden = true
            self.viewModel.getFollwerData(user_id: UserDefaultModule.shared.getUserData()?.user_id ?? "", offset: "\(self.offset)",profile_id: userId, onSuccess: { (success) in
                
                if !success {
                    self.isFound = false
                    if self.followersListArray.count == 0 {
                        self.noItemStackView.isHidden = false
                    }
                    else {
                        self.noItemStackView.isHidden = true
                    }
                }
                else {
                    if self.offset == 0 {
                        self.followersListArray.removeAll()
                    }
                    if self.viewModel.followerListModel?.result != nil {
                        self.followersListArray += self.viewModel.followerListModel!.result
                    }
                    else {
                        self.isFound = false
                    }
                    if self.followersListArray.count == 0 {
                        self.noItemStackView.isHidden = false
                    }
                    else {
                        self.noItemStackView.isHidden = true
                    }
                }
                group.leave()
            }) { (failure) in
                self.noItemStackView.isHidden = false
                group.leave()
            }
        }
        else if self.view.tag == 3 {
            group.enter()
            self.reviewView.isHidden = true
            self.viewModel.getFollowingData(user_id: UserDefaultModule.shared.getUserData()?.user_id ?? "", offset: "\(self.offset)",profile_id: userId, onSuccess: { (success) in
                if !success {
                    self.isFound = false
                    if self.follwingListArray.count == 0 {
                        self.noItemStackView.isHidden = false
                    }
                    else {
                        self.noItemStackView.isHidden = true
                    }
                }
                else {
                    if self.offset == 0 {
                        self.follwingListArray.removeAll()
                    }
                    if self.viewModel.followingListModel?.result != nil {
                        self.follwingListArray += self.viewModel.followingListModel!.result
                    }
                    if self.follwingListArray.count == 0 {
                        self.noItemStackView.isHidden = false
                    }
                    else {
                        self.noItemStackView.isHidden = true
                    }
                }
                group.leave()
            }) { (failure) in
                self.noItemStackView.isHidden = false
                group.leave()
            }
        }
        else {
            self.reviewView.isHidden = false
            if self.reviewBtn.currentTitle == "Recived" {
                group.enter()
                self.viewModel.getReviewDeta(user_id: userId, offset: "\(self.offset)",profile_id: userId,type: "review", onSuccess: { (success) in
                    if !success {
                        self.isFound = false
                        if self.reviewListArray.count == 0 {
                            self.noItemStackView.isHidden = false
                        }
                        else {
                            self.noItemStackView.isHidden = true
                        }
                    }
                    else {
                        if self.offset == 0 {
                            self.reviewListArray.removeAll()
                        }
                        if self.viewModel.reviewModel?.result != nil {
                            self.reviewListArray += self.viewModel.reviewModel!.result
                        }
                        if self.reviewListArray.count == 0 {
                            self.noItemStackView.isHidden = false
                        }
                        else {
                            self.noItemStackView.isHidden = true
                        }
                    }
                    group.leave()
                }) { (failure) in
                    self.noItemStackView.isHidden = false
                    group.leave()
                }
            }
            else {
                group.enter()
                self.viewModel.getReviewDeta(user_id: userId, offset: "\(self.offset)",profile_id: userId,type: "pending", onSuccess: { (success) in
                    if !success {
                        self.isFound = false
                        if self.notificationArray.count == 0 {
                            self.noItemStackView.isHidden = false
                        }
                        else {
                            self.noItemStackView.isHidden = true
                        }
                    }
                    else {
                        
                        if self.offset == 0 {
                            self.notificationArray.removeAll()
                        }
                        if self.viewModel.notificationModel?.result != nil {
                            self.notificationArray += self.viewModel.notificationModel!.result
                        }
                        else {
                            self.isFound = false
                        }
                        if self.notificationArray.count == 0 {
                            self.noItemStackView.isHidden = false
                        }
                        else {
                            self.noItemStackView.isHidden = true
                        }
                    }
                    group.leave()
                }) { (failure) in
                    self.noItemStackView.isHidden = false
                    group.leave()
                }
            }
        }
        group.enter()
        self.viewModel.getFollowedUserId(user_id: (UserDefaultModule.shared.getUserData()?.user_id ?? ""), onSuccess: { (success) in
            self.follwedArray.removeAll()
            if success {
                if self.viewModel.followerModel?.result != nil {
                    self.follwedArray = self.viewModel.followerModel?.result ?? [String]()
                }
            }
            group.leave()
        }) { (failure) in
            group.leave()
        }
        group.notify(queue: DispatchQueue.main) {
            self.bottomLoader.stopAnimating()
            self.refreshControl.endRefreshing()
            self.tableView.reloadData()
        }
    }
}
extension FollowAndReviewViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    func numberOfSections(in tableView: UITableView) -> Int {
        if self.view.tag == 2 {
            return self.followersListArray.count
        }
        else if self.view.tag == 3 {
            return self.follwingListArray.count
        }
        else {
            if self.reviewBtn.currentTitle == "Recived" {
                return self.reviewListArray.count
            }else{
                return self.notificationArray.count
            }
        }
    }
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 8
    }
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        return 0
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "FollowAndReviewTableCell") as! FollowAndReviewTableCell
        cell.userImageView.isUserInteractionEnabled = true
        cell.userImageView.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(self.profileImageAct(_:))))
        cell.followButton.tag = indexPath.section
        cell.followButton.addTarget(self, action: #selector(followButtonAct(_:)), for: .touchUpInside)
        cell.userImageView.tag = indexPath.section
        var totalCount = 0
        if self.view.tag != 4 {
            if self.view.tag == 2 {
                cell.loadData(self.followersListArray[indexPath.section], follwedArray: self.follwedArray)
                totalCount = self.followersListArray.count
            }
            else if self.view.tag == 3 {
                cell.loadData(self.follwingListArray[indexPath.section], follwedArray: self.follwedArray)
                totalCount = self.follwingListArray.count
            }
        }
        else {
            if self.reviewBtn.currentTitle == "Recived" {
                if self.reviewListArray.count > indexPath.section {
                    cell.loadReviewData(self.reviewListArray[indexPath.section])
                }
                totalCount = self.reviewListArray.count
            }else{
                let cell = tableView.dequeueReusableCell(withIdentifier: "NotificationTableViewCell") as! NotificationTableViewCell
                if self.notificationArray.count > indexPath.section {
                    cell.loadData(self.notificationArray[indexPath.section])
                }
                totalCount = self.notificationArray.count
                cell.ReviewBtn.tag = indexPath.section
                cell.ReviewBtn.isUserInteractionEnabled = true
                cell.ReviewBtn.addTarget(self, action: #selector(self.ReviewBtnAct(_:)), for: .touchUpInside)
                return cell
            }
        }
        if indexPath.row == (totalCount - 1) && self.isFound && totalCount >= 20{
            self.offset = totalCount
            self.bottomLoader.startAnimating()
            self.loadData()
        }
        return cell
    }

@objc func ReviewBtnAct(_ sender: UIButton) {
    let tag = sender.tag
    let notification = self.notificationArray[tag]
    let pageObj = WriteReviewViewController()
    pageObj.buyer_id = "\(notification.userId ?? 0)"
    pageObj.reviewID = "\(notification.review_id ?? "")"
    pageObj.item_id = "\(notification.itemId ?? 0)"
    pageObj.logid = notification.msg_id ?? ""
    pageObj.isFromNotification = true
    pageObj.review_type = notification.type ?? ""
    self.delegate.navigationController.pushViewController(pageObj, animated: true)
}
    @objc func profileImageAct(_ sender: UITapGestureRecognizer) {
        if let profileViewTag = sender.view?.tag {
            var userVal = ""
            if self.view.tag == 2 {
                if self.followersListArray.count > profileViewTag {
                    userVal = "\(self.followersListArray[profileViewTag].userId ?? 0)"
                }
            }
            else if self.view.tag == 3 {
                if self.follwingListArray.count > profileViewTag {
                    userVal = "\(self.follwingListArray[profileViewTag].userId ?? 0)"
                }
            }
            else if self.view.tag == 4 {
                if (self.reviewListArray.count) > profileViewTag {
                    userVal = "\(self.reviewListArray[profileViewTag].userId ?? 0)"

                }
            }
            if userVal != self.userId {
                let pageObj = ViewProfileViewController()
                pageObj.userId = "\(userVal)"
                self.delegate.navigationController.pushViewController(pageObj, animated: true)
            }
        }
    }
    @objc func followButtonAct(_ sender: UIButton) {
        if (UserDefaultModule.shared.getUserData()?.user_id ?? "" != "") {
            var userId = ""
            if self.view.tag == 2 {
                userId = "\(self.followersListArray[sender.tag].userId ?? 0)"
            }
            else {
                userId = "\(self.follwingListArray[sender.tag].userId ?? 0)"
            }
            
            let type = sender.currentImage == #imageLiteral(resourceName: "Follow") ? "unfollow" : "follow"
            if type == "follow" {
                self.follwedArray.append(userId)
                sender.setImage(#imageLiteral(resourceName: "Follow"), for: .normal)
                sender.backgroundColor = UIColor(named: "AppThemeColor")
            }
            else {
                self.follwedArray.removeAll(where: {$0 == userId})
                sender.setImage(#imageLiteral(resourceName: "unFollow"), for: .normal)
                sender.backgroundColor = UIColor(named: "FollwerButtonColor")
            }
            self.viewModel.followUser(user_id: UserDefaultModule.shared.getUserData()?.user_id ?? "", follow_id: userId, type: type, onSuccess: { (success) in
                if !success {
                    self.loadData()
                }
            }) { (failure) in
            }
        }
        else{
            self.delegate.initVC(initialView: InitialViewController())
        }

    }
}

