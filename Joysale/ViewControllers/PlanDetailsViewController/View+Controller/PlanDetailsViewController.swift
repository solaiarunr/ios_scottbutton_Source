//
//  PlanDetailsViewController.swift
//  Joysale
//
//  Created by HTS-Air on 31/01/24.
//

import UIKit
import Braintree
import BraintreeDropIn

class PlanDetailsViewController: UIViewController,UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout,BTViewControllerPresentingDelegate {
    
    
    @IBOutlet weak var PlanDetailsCV: UICollectionView!
    var viewModel = PlanViewModel()
    var braintree: BTAPIClient?
    var stripeModel = StripeDataModel()
    var viewModel1 = ProfileViewModel()
    let delegate = UIApplication.shared.delegate as! AppDelegate
    let viewMode2 = AdminViewModel()

    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.configUI()
        // Do any additional setup after loading the view.
    }

func getPlans() {
    self.viewModel.getPlanData(onSuccess: { (success) in
        print(success)
        self.PlanDetailsCV.reloadData()
    }) { (failure) in

    }
    self.viewModel1.getProfileData(user_id: (UserDefaultModule.shared.getUserData()?.user_id ?? ""), user_name: "",profile_id: "",type: "", onSuccess: { (success) in
        print(success)
    
        UserDefaultModule().setplanStatus(plan_Status: self.viewModel1.profileModel?.result.plan_activate_status ?? "")
        UserDefaultModule().setRemaining_post(remaining_post: self.viewModel1.profileModel?.result.remaining_post ?? "")
        UserDefaultModule().setDuration(duration: self.viewModel1.profileModel?.result.duration ?? "")
        UserDefaultModule().setplan_type(plan_type: self.viewModel1.profileModel?.result.plan_type ?? "")
        UserDefaultModule().setsubscription_id(duration: self.viewModel1.profileModel?.result.subscription_id ?? "")
        
        self.viewMode2.getSubscriData(user_id: "\(UserDefaultModule().getUserData()?.user_id ?? "")" , onSuccess:{ (success) in
            print(success)
            if self.viewMode2.subcribeDetailModel?.status == "true" {
                if self.viewMode2.subcribeDetailModel?.result != nil{
                    let result  = self.viewMode2.subcribeDetailModel?.result
                    UserDefaultModule().setnon_reccuring_plan(duration: result?.non_recurring_plan ?? "")
                    UserDefaultModule().setautorenewal_status(duration: result?.autorenewal_status ?? "")
                }
            }
        })
        { (failure) in
            Utility.shared.stopAnimation(viewController: self)
        }

    }) { (failure) in

    }
}
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return viewModel.PlanresultModel?.result.subscriptions.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        let cellWidth = PlanDetailsCV.frame.size.width // Add some padding
        let cellHeight = PlanDetailsCV.frame.size.height
        return CGSize(width: cellWidth, height: cellHeight)
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "PlanDetailCollectionViewCell", for: indexPath) as! PlanDetailCollectionViewCell
        let Plans = viewModel.PlanresultModel?.result.subscriptions[indexPath.row]

        cell.PlanValidityLbl.text = Plans?.name
        cell.PlanCostLbl.text = Plans?.price
        cell.PlanDetailLbl.text = Plans?.name
        if Plans?.total_post ?? "" == "1" {
            cell.PostCountLbl.text = "\(Plans?.total_post ?? "") Post"
        }else{
            cell.PostCountLbl.text = "\(Plans?.total_post ?? "") Posts"
        }
        if Plans?.total_duration ?? "" == "1" {
            cell.DurationDaysLbl.text = "\(Plans?.total_duration ?? "")"
        }else{
            cell.DurationDaysLbl.text = "\(Plans?.total_duration ?? "")"
        }
        var price = (Plans?.subscription_price ?? "")
        if price == "0" || price == "" {
            cell.PayBtn.setTitle("Get it", for: .normal)
        }else{
            cell.PayBtn.setTitle("Pay", for: .normal)
        }
        cell.PayBtn.addTarget(self, action: #selector(self.PayButtonAct(_:)), for: .touchUpInside)
        cell.PayBtn.tag = indexPath.row
        return cell
    }
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.isNavigationBarHidden = false
        
        NotificationCenter.default.addObserver(self, selector: #selector(self.barButtonAction(_:)), name: Notification.Name("BarButtonAction"), object: nil)
        
    }
    override func viewWillDisappear(_ animated: Bool) {
        self.navigationController?.isNavigationBarHidden = false
        
        NotificationCenter.default.removeObserver(self, name: Notification.Name("BarButtonAction"), object: nil)
    }
    @objc func barButtonAction(_ notification: Notification) {
        
        self.navigationController?.popViewController(animated: true)
        
    }
    
    func configUI() {
        self.navigationController?.customNavigationBarView(title: "Plans", fColor: "whitecolor", fontName: UIFont(name: APP_FONT_REGULAR, size: 20), vc: self)
        self.navigationController?.customRightBarButtonView(title: "", fColor: "whitecolor", fontName: UIFont(name: APP_FONT_REGULAR, size: 18), imageName: "detail_back", isLeft: true, vc: self, transparantView: false)
        self.PlanDetailsCV.delegate = self
        self.PlanDetailsCV.dataSource = self
        self.PlanDetailsCV.register(UINib(nibName: "PlanDetailCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "PlanDetailCollectionViewCell")
        self.getPlans()
    }
//}
//
//extension PlanDetailsViewController: BTViewControllerPresentingDelegate {
    @objc func PayButtonAct(_ sender: UIButton) {
        let cSymbol = (self.viewModel.PlanresultModel?.result.currency_code ?? "").trimmingCharacters(in: .whitespaces)
        var price = (self.viewModel.PlanresultModel?.result.subscriptions[sender.tag].subscription_price ?? "")
        var subscriptionId = (self.viewModel.PlanresultModel?.result.subscriptions[sender.tag].id ?? "")
        if (UserDefaultModule.shared.remaining_post() ?? "") == "0" || (UserDefaultModule.shared.remaining_post() ?? "") == "" {
            if price == "0" || price == "" {
                if (UserDefaultModule.shared.plan_Status() ?? "") != "true" {
                    self.payAct(type: "braintree", token: "", subscriptionId: subscriptionId, amount: price)
                }else{
                    let alert = UIAlertController(title: getLanguage["alert"] ?? "", message: "You have already used the Free plan. You can purchase any pricing plan to post your products.", preferredStyle: .alert)
                    alert.addAction(UIAlertAction(title: getLanguage["ok"], style: .default, handler: { (UIAlertAction) in
                    }))
                    self.present(alert, animated: true, completion: nil)
                }
            }else{
                if (UserDefaultModule.shared.subscription_id() ?? "") != subscriptionId {
                    // Create a payment request
                    self.presentStripe(index: sender.tag)
                }else{
                    let alert = UIAlertController(title: getLanguage["alert"] ?? "", message: "You have already Purchase this plan, Please choose some other plan.", preferredStyle: .alert)
                    alert.addAction(UIAlertAction(title: getLanguage["ok"], style: .default, handler: { (UIAlertAction) in
                    }))
                    self.present(alert, animated: true, completion: nil)
                }
            }
        }else{
            if (UserDefaultModule.shared.non_reccuring_plan() ?? "") != "true" && (UserDefaultModule.shared.autorenewal_status() ?? "") != "true" {
                if price == "0" || price == "" {
                    let alert = UIAlertController(title: getLanguage["alert"] ?? "", message: "You can purchase any pricing plan to post your products.", preferredStyle: .alert)
                    alert.addAction(UIAlertAction(title: getLanguage["ok"], style: .default, handler: { (UIAlertAction) in
                    }))
                    self.present(alert, animated: true, completion: nil)
                }else{
                    if (UserDefaultModule.shared.subscription_id() ?? "") != subscriptionId {
                        // Create a payment request
                        self.presentStripe(index: sender.tag)
                    }else{
                        let alert = UIAlertController(title: getLanguage["alert"] ?? "", message: "You have already Purchase this plan, Please choose some other plan.", preferredStyle: .alert)
                        alert.addAction(UIAlertAction(title: getLanguage["ok"], style: .default, handler: { (UIAlertAction) in
                        }))
                        self.present(alert, animated: true, completion: nil)
                    }
                }
            }else{
                let alert = UIAlertController(title: getLanguage["alert"] ?? "", message:"You already have a plan" , preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: getLanguage["ok"], style: .default, handler: { (UIAlertAction) in
                    
                }))
                self.present(alert, animated: true, completion: nil)
            }
        }
    }
    
    @objc func paymentforbraintree(subscription_id: String,amount: String) {
        let request = BTDropInRequest()
        let dropInViewController = BTDropInController(authorization: self.stripeModel.client_token, request: request)
        { (controller, result, error) in
            if let error = error {
                print("Error: \(error)")
            } else if let result = result {
                if let nonce = result.paymentMethod?.nonce {
                    // Send nonce to your server to complete payment
                    print("Payment nonce: \(nonce)")
                    self.payAct(type: "braintree", token: nonce, subscriptionId: subscription_id, amount: amount)

                } else {
                    print("User cancelled payment")
                    self.view.isUserInteractionEnabled = true
                }
            }
            controller.dismiss(animated: true, completion: nil)
        }
        
        self.present(dropInViewController!, animated: true, completion: nil)
    }
    func payAct(type: String, token: String,subscriptionId: String,amount: String) {
        Utility.shared.startAnimation(viewController: self)
        let cSymbol = (self.viewModel.PlanresultModel?.result.currency_code ?? "").trimmingCharacters(in: .whitespaces)
        self.viewModel.PlanSubscription(subscription_id: subscriptionId, payment_type: type, user_id: (UserDefaultModule.shared.getUserData()?.user_id ?? ""), pay_nonce: token, currency_code: cSymbol, amount: amount, onSuccess: { (success) in
            self.viewModel1.getProfileData(user_id: (UserDefaultModule.shared.getUserData()?.user_id ?? ""), user_name: "",profile_id: "",type: "", onSuccess: { (success) in
                print(success)
            
                UserDefaultModule().setplanStatus(plan_Status: self.viewModel1.profileModel?.result.plan_activate_status ?? "")
                UserDefaultModule().setRemaining_post(remaining_post: self.viewModel1.profileModel?.result.remaining_post ?? "")
                UserDefaultModule().setDuration(duration: self.viewModel1.profileModel?.result.duration ?? "")
                UserDefaultModule().setplan_type(plan_type: self.viewModel1.profileModel?.result.plan_type ?? "")
                UserDefaultModule().setsubscription_id(duration: self.viewModel1.profileModel?.result.subscription_id ?? "")
                Utility.shared.stopAnimation(viewController: self)
                let alert = UIAlertController(title: getLanguage["alert"] ?? "", message: (self.viewModel.Planresult?.message ?? ""), preferredStyle: .alert)
                if self.viewModel.Planresult?.status == "true" {
                    alert.message = getLanguage["plan_purchased"] ?? "plan_purchased"
                }else{
                    alert.message = self.viewModel.Planresult?.message
                }
                alert.addAction(UIAlertAction(title: getLanguage["ok"], style: .cancel, handler: { (UIAlertAction) in
                    let pageObj = SubcriptionDetailPage()
                    pageObj.isbacktotab = true
                    self.delegate.navigationController.pushViewController(pageObj, animated: true)
                }))
                self.present(alert, animated: true, completion: nil)
            }) { (failure) in
                let alert = UIAlertController(title: getLanguage["alert"] ?? "", message: "Something went worng", preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: getLanguage["ok"], style: .cancel, handler: nil))
                self.present(alert, animated: true, completion: nil)
            }
           
        }) { (failure) in
            Utility.shared.stopAnimation(viewController: self)
        }
    }
    @objc func presentStripe(index: Int) {
        if UserDefaultModule.shared.getAppLanguage().capitalized == "Arabic" {
            UIView.appearance().semanticContentAttribute = .forceLeftToRight
        }
        let cSymbol = (self.viewModel.PlanresultModel?.result.currency_code ?? "").trimmingCharacters(in: .whitespaces)
        var price = (self.viewModel.PlanresultModel?.result.subscriptions[index].subscription_price ?? "")
        var subscriptionId = (self.viewModel.PlanresultModel?.result.subscriptions[index].id ?? "")
        let viewModel = StripeDataViewModel()
        viewModel.getStripeDetails(amount: price, currency: cSymbol) { (success) in
            if viewModel.stripeModel?.status != "false" {
                guard let viewData = viewModel.stripeModel else {
                    return
                }
                self.stripeModel = viewData
                self.paymentforbraintree(subscription_id: subscriptionId, amount: price)
            }
            else {
                let alert = UIAlertController(title: nil, message: getLanguage["amount_too_small"] ?? "", preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: getLanguage["ok"] ?? "", style: .cancel, handler: nil))
//                self.payButton.isUserInteractionEnabled = true
                self.present(alert, animated: true, completion: nil)
            }
        } onFailure: { (failure) in
            let alert = UIAlertController(title: nil, message: getLanguage["amount_too_small"] ?? "", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: getLanguage["ok"] ?? "", style: .cancel, handler: nil))
//            self.payButton.isUserInteractionEnabled = true
            self.present(alert, animated: true, completion: nil)
        }

    }
    func paymentDriver(_ driver: Any, requestsPresentationOf viewController: UIViewController) {
        self.present(viewController, animated: true, completion: nil)
    }
    
    func paymentDriver(_ driver: Any, requestsDismissalOf viewController: UIViewController) {
        self.dismiss(animated: true, completion: nil)
    }
}
