//
//  SubcriptionDetailPage.swift
//  Joysale_Swift
//
//  Created by MAC pro 2.9Ghz on 07/12/20.
//  Copyright © 2020 Hitasoft. All rights reserved.
//

import UIKit

class SubcriptionDetailPage: UIViewController {
    
    @IBOutlet weak var subscripeButton: UIButton!
    @IBOutlet weak var cancelButton: UIButton!
    @IBOutlet weak var wholeView: UIView!
    @IBOutlet weak var currentSubscriptionTitleLabel: UILabel!
    @IBOutlet weak var currentSubscriptionLabel: UILabel!
    @IBOutlet weak var availablePostTitleLabel: UILabel!
    @IBOutlet weak var availablePostLabel: UILabel!
    @IBOutlet weak var statusTitleLabel: UILabel!
    @IBOutlet weak var statusLabel: UILabel!
    @IBOutlet weak var paicePaidTitleLabel: UILabel!
    @IBOutlet weak var paicePaidLabel: UILabel!
    @IBOutlet weak var remainingTitleLabel: UILabel!
    @IBOutlet weak var remainingLabel: UILabel!
    @IBOutlet weak var noItemDesLabel: UILabel!
    @IBOutlet weak var noItemTitleLabel: UILabel!
    @IBOutlet weak var noItemStackView: UIStackView!
    
    let dateformatter = DateFormatter()
    var viewModel1 = ProfileViewModel()

    let viewModel = AdminViewModel()
    let delegate = UIApplication.shared.delegate as! AppDelegate
    var isTabBar = false
    var isbacktotab = false
    //let getRes  = SubscribtionStatusResultModel!
    override func viewDidLoad() {
        super.viewDidLoad()
        self.view.addSubview(indicatorView)
        self.configUI()
    }
    override var preferredStatusBarStyle: UIStatusBarStyle {
        return .lightContent
    }
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.isNavigationBarHidden = false
        NotificationCenter.default.addObserver(self, selector: #selector(self.barButtonAction(_:)), name: Notification.Name("BarButtonAction"), object: nil)
        self.loadData()
        
    }
    override func viewWillDisappear(_ animated: Bool) {
        self.navigationController?.isNavigationBarHidden = false
        NotificationCenter.default.removeObserver(self, name: Notification.Name("BarButtonAction"), object: nil)
    }
    @objc func barButtonAction(_ notification: Notification) {
        print(notification)
        if let isLeft = notification.userInfo?["isLeft"] as? Int {
            if isTabBar {
                delegate.initVC(initialView: TabbarController())
            }
            else {
                if isbacktotab {
                    delegate.initVC(initialView: TabbarController())
                }else{
                    self.navigationController?.popViewController(animated: true)
                }
            }
        }
    }
    
    func configUI() {
        self.subscripeButton.isHidden = true
        self.noItemStackView.isHidden = true
        self.cancelButton.isHidden = true
        //self.subscripeButton.config(color: UIColor(named: "AppThemeColor"), font: UIFont(name: APP_FONT_REGULAR, size: 16), align: .center, title: "subscribe now")
        self.subscripeButton.config(color: UIColor(named: "whitecolor"), font: UIFont(name: APP_FONT_REGULAR, size: 16), align: .center, title: "Upgrade plan")
        self.cancelButton.config(color: UIColor(named: "whitecolor"), font: UIFont(name: APP_FONT_REGULAR, size: 16), align: .center, title: "Cancel plan")
        self.cancelButton.setBorder(color: UIColor(named: "AppThemeColor"))
        self.cancelButton.backgroundColor = UIColor(named: "AppThemeColor")
        self.subscripeButton.setBorder(color: UIColor(named: "AppThemeColor"))
        self.subscripeButton.backgroundColor = UIColor(named: "AppThemeColor")

        self.navigationController?.customRightBarButtonView(title: "", fColor: "whitecolor", fontName: UIFont(name: APP_FONT_REGULAR, size: 14), imageName: "detail_back", isLeft: true, vc: self, transparantView: false)
        self.navigationController?.customNavigationBarView(title: "Plan Details", fColor: "whitecolor", fontName: UIFont(name: APP_FONT_REGULAR, size: 20), vc: self)

        self.currentSubscriptionTitleLabel.config(color: UIColor(named: "SecondaryTextColor"), font: UIFont(name: APP_FONT_REGULAR, size: 15), align: .left, text: "Plan Name")
        
        self.currentSubscriptionLabel.config(color: UIColor(named: "AppTextColor"), font: UIFont(name: APP_FONT_REGULAR, size: 15), align: .left, text: "")
        
        self.availablePostTitleLabel.config(color: UIColor(named: "SecondaryTextColor"), font: UIFont(name: APP_FONT_REGULAR, size: 15), align: .left, text: "Plan renewal date")
        
        self.availablePostLabel.config(color: UIColor(named: "AppTextColor"), font: UIFont(name: APP_FONT_REGULAR, size: 15), align: .left, text: "")
        
        self.statusTitleLabel.config(color: UIColor(named: "SecondaryTextColor"), font: UIFont(name: APP_FONT_REGULAR, size: 15), align: .left, text: "Plan type")
        
        self.statusLabel.config(color: UIColor(named: "AppTextColor"), font: UIFont(name: APP_FONT_REGULAR, size: 19), align: .left, text: "")
       
        self.paicePaidTitleLabel.config(color: UIColor(named: "SecondaryTextColor"), font: UIFont(name: APP_FONT_REGULAR, size: 15), align: .left, text: "Price paid")
        
        self.paicePaidLabel.config(color: UIColor(named: "AppTextColor"), font: UIFont(name: APP_FONT_REGULAR, size: 19), align: .left, text: "")
        
        self.remainingTitleLabel.config(color: UIColor(named: "SecondaryTextColor"), font: UIFont(name: APP_FONT_REGULAR, size: 15), align: .left, text: "No of post remaining")

        self.remainingLabel.config(color: UIColor(named: "AppTextColor"), font: UIFont(name: APP_FONT_REGULAR, size: 19), align: .left, text: "")
        
        self.noItemTitleLabel.config(color: UIColor(named: "AppTextColor"), font: UIFont(name: APP_FONT_REGULAR, size: 15), align: .center, text: "sorry")
        
        self.noItemDesLabel.config(color: UIColor(named: "SecondaryTextColor"), font: UIFont(name: APP_FONT_REGULAR, size: 14), align: .center, text: "no subscribtion found")
        
    }
    func loadData(){
        // UserDefaultModule.shared.getUserData()?.userId ?? ""
        Utility.shared.startAnimation(viewController: self)
        
        self.viewModel.getSubscriData(user_id: "\(UserDefaultModule().getUserData()?.user_id ?? "")" , onSuccess:{ (success) in
            print(success)
            if self.viewModel.subcribeDetailModel?.status == "true" {
                if self.viewModel.subcribeDetailModel?.result != nil{
                    let result  = self.viewModel.subcribeDetailModel?.result
                    
                    self.currentSubscriptionLabel.text = result?.name
                    if let timestamp = UserDefaultModule.shared.duration() {
                        let date = Date(timeIntervalSince1970: TimeInterval(timestamp) ?? 0)
                        // Use 'date' here
                        self.dateformatter.dateFormat = "dd-MM-yyyy"
                        self.availablePostLabel.text = self.dateformatter.string(from: date)
                    }
                    if result?.autorenewal_status == "true"{
                        self.availablePostTitleLabel.config(color: UIColor(named: "SecondaryTextColor"), font: UIFont(name: APP_FONT_REGULAR, size: 15), align: .left, text: "Plan renewal date")
                    }else{
                        self.availablePostTitleLabel.config(color: UIColor(named: "SecondaryTextColor"), font: UIFont(name: APP_FONT_REGULAR, size: 15), align: .left, text: "Plan expiry date")
                    }
                    self.statusLabel.text = result?.plan_type
                    self.paicePaidLabel.text = result?.subscription_price
                    self.remainingLabel.text = result?.remaining_post
                    
                    if result?.price_paid == "Free"{
                        if (UserDefaultModule.shared.remaining_post() ?? "" == "0") || (UserDefaultModule.shared.remaining_post() ?? "" == "") {
                            self.cancelButton.isHidden = true
                            self.subscripeButton.isHidden = false
                        }else{
                            self.cancelButton.isHidden = true
                            self.subscripeButton.isHidden = true
                        }
                    }else{
                        if result?.autorenewal_status == "true"{
                            self.cancelButton.isHidden = false
                            self.subscripeButton.isHidden = true
                        }else{
                            if result?.non_recurring_plan != "true" {
                                self.subscripeButton.isHidden = false
                            }else{
                                self.subscripeButton.isHidden = true
                            }
                            self.cancelButton.isHidden = true
                        }
                    }
                   
                }
            }
            else if self.viewModel.subcribeDetailModel?.status == "false"{
                self.view.backgroundColor = .white
                self.wholeView.isHidden = true
                self.noItemStackView.isHidden = false
            }
            Utility.shared.stopAnimation(viewController: self)
        })
        { (failure) in
            Utility.shared.stopAnimation(viewController: self)
        }
    }
    @IBAction func cancelButtonAct(_ sender: UIButton) {
        
        let alert = UIAlertController(title: getLanguage["alert"] ?? "", message: "Are you sure want to cancel", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: getLanguage["yes"], style: .default, handler: { (UIAlertAction) in
            self.cancelPlanRenual()
        }))
        alert.addAction(UIAlertAction(title: getLanguage["no"], style: .cancel, handler: { (UIAlertAction) in

        }))
        self.present(alert, animated: true, completion: nil)
    }
    
    func cancelPlanRenual() {
        Utility.shared.startAnimation(viewController: self)
        self.viewModel.cancelPlan(user_id: "\(UserDefaultModule().getUserData()?.user_id ?? "")" , onSuccess:{ (success) in
            print(success)
            if self.viewModel.cancelPlan?.status == "true" {
                let alert = UIAlertController(title: nil, message: self.viewModel.cancelPlan?.message ?? "", preferredStyle: UIAlertController.Style.alert)
                alert.addAction(UIAlertAction(title: getLanguage["ok"], style: .default, handler: { (UIAlertAction) in
                    self.navigationController?.popViewController(animated: true)
                    self.viewModel1.getProfileData(user_id: (UserDefaultModule.shared.getUserData()?.user_id ?? ""), user_name: "",profile_id: "",type: "", onSuccess: { (success) in
                        print(success)
                    
                        UserDefaultModule().setplanStatus(plan_Status: self.viewModel1.profileModel?.result.plan_activate_status ?? "")
                        UserDefaultModule().setRemaining_post(remaining_post: self.viewModel1.profileModel?.result.remaining_post ?? "")
                        UserDefaultModule().setDuration(duration: self.viewModel1.profileModel?.result.duration ?? "")
                        UserDefaultModule().setplan_type(plan_type: self.viewModel1.profileModel?.result.plan_type ?? "")
                        UserDefaultModule().setsubscription_id(duration: self.viewModel1.profileModel?.result.subscription_id ?? "")

                    }) { (failure) in

                    }
                }))
                self.navigationController?.present(alert, animated: true, completion: nil)
            }
            else {
                let alert = UIAlertController(title: nil, message: self.viewModel.cancelPlan?.message ?? "", preferredStyle: UIAlertController.Style.alert)
                alert.addAction(UIAlertAction(title: getLanguage["ok"], style: .default, handler: { (UIAlertAction) in
                }))
                self.navigationController?.present(alert, animated: true, completion: nil)
            }
            
            Utility.shared.stopAnimation(viewController: self)
        })
        { (failure) in
            Utility.shared.stopAnimation(viewController: self)
        }
    }
    @IBAction func subscripeButtonAct(_ sender: UIButton) {
        let pageObj = PlanDetailsViewController()
        self.navigationController?.pushViewController(pageObj, animated: true)
    }
    
}
