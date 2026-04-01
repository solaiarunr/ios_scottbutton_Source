//
//  RequestCollectViewController.swift
//  Joysale
//
//  Created by HTS-Air on 15/02/24.
//

import UIKit

class RequestCollectViewController: UIViewController {
    
    @IBOutlet weak var TitleLbl: UILabel!
    @IBOutlet weak var DescLbl: UILabel!
    @IBOutlet weak var descTextView: UITextView!
    @IBOutlet weak var confirmBtn: UIButton!
    @IBOutlet weak var closeBtn: UIButton!
    @IBOutlet weak var activityIndicatorView: UIActivityIndicatorView!
    @IBOutlet weak var aboutImgView: UIImageView!
    let delegate = UIApplication.shared.delegate as! AppDelegate

    var titletype = ""
    var desc = ""
    var typeon = ""

    var itemDetails: ItemModel?
    var viewModel = ItemDetailsViewModel()
    var titletext = String()
    var sellingoptiontype = String()
    override func viewDidLoad() {
        super.viewDidLoad()
        self.descTextView.delegate = self
        self.activityIndicatorView.isHidden = true
        // Set the initial placeholder text
        descTextView.text = "Thank you for committing yourself to Purchasing this item if you wish to send an additional message to the seller you can type it in here: "
        descTextView.textColor = UIColor.lightGray
        descTextView.layer.borderWidth = 1.0
        
        if #available(iOS 13.0, *) {
            descTextView.layer.borderColor = UIColor.systemGray6.cgColor
            descTextView.textColor = UIColor.systemGray2
        } else {
            descTextView.textColor = UIColor.systemGray
        }
        descTextView.layer.cornerRadius = 6.0
        self.TitleLbl.text = self.titletext
        if sellingoptiontype == "fixedprice" {
            self.typeon = "fixed_price"
        }else if sellingoptiontype == "givingaway" {
            self.typeon = "giving_away"
        }else{
            self.typeon = "wanted_item"
        }
        self.configUI()
        // Do any additional setup after loading the view.
    }
    
    @IBAction func closeBtn_Act(_ sender: Any) {
        self.dismiss(animated: true)
    }
    
    @IBAction func confirmBtn_Act(_ sender: Any) {
        let alert = UIAlertController(title: getLanguage["alert"] ?? "", message: "Should not be Empty, Please Enter some text", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: getLanguage["ok"] ?? "", style: .cancel, handler: nil))
        self.descTextView.endEditing(true)
        if self.descTextView.tag == 0 || self.descTextView.text == "" {
            alert.message = getLanguage["Should not be Empty, Please Enter some text"] ?? ""
            self.present(alert, animated: true, completion: nil)
        }
        else {
            self.getChatIdValue()
        }
    }
    
    override var preferredStatusBarStyle: UIStatusBarStyle {
          return .lightContent
    }
    
    func configUI() {
        self.descTextView.config(color: UIColor(named: "Placeholdercolor") ?? .white, font: UIFont(name: APP_FONT_REGULAR, size: 15), align: .left, text: "request_desc")
        self.confirmBtn.cornerViewMiniumRadius()
        
//        self.descTextView.textContainerInset = UIEdgeInsets.zero
//        self.descTextView.textContainer.lineFragmentPadding = 0
//        self.view.isUserInteractionEnabled = true
        self.descTextView.setLeftPadding4()
        self.confirmBtn.layer.maskedCorners = [.layerMinXMaxYCorner,.layerMaxXMaxYCorner]
        self.confirmBtn.layer.cornerRadius = 6
        let tapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(imageTapped))
        aboutImgView.isUserInteractionEnabled = true
        aboutImgView.addGestureRecognizer(tapGestureRecognizer)

        ADMIN_VIEW_MODEL.getsellingDetails(type: typeon, onSuccess: { (success) in
            self.titletype = ADMIN_VIEW_MODEL.aboutItemModel?.result.title ?? ""
            self.desc = ADMIN_VIEW_MODEL.aboutItemModel?.result.description ?? ""
        }) { (failure) in
            
        }
    }
    @objc func imageTapped() {
        let pageObj = HelpViewController()
        pageObj.isFromHelp = true
        pageObj.viewType = self.titletype
        pageObj.titletype = self.titletype
        pageObj.desc = self.desc
        pageObj.aboutsell = true
        self.dismiss(animated: false)
        self.delegate.navigationController.pushViewController(pageObj, animated: true)
    }


    func getChatIdValue() {
        self.view.endEditing(true)
        self.activityIndicatorView.startAnimating()
        self.activityIndicatorView.isHidden = false
        self.confirmBtn.tintColor = UIColor(named: "lightWhite")
        self.view.isUserInteractionEnabled = false
        self.viewModel.getChatIdAct(sender_id: (UserDefaultModule.shared.getUserData()?.user_id ?? ""), receiver_id: (self.itemDetails?.sellerId ?? ""), onSuccess: { (success) in
            if success {
                self.sendChatAfterID(self.viewModel.itemChatModel?.chatId ?? "")
            }
            else {
                self.view.isUserInteractionEnabled = true
                self.activityIndicatorView.stopAnimating()
                self.activityIndicatorView.isHidden = true
                self.confirmBtn.tintColor = UIColor(named: "whitecolor")
            }
        }) { (failure) in
            self.view.isUserInteractionEnabled = true
            self.activityIndicatorView.stopAnimating()
            self.activityIndicatorView.isHidden = true
            self.confirmBtn.tintColor = UIColor(named: "whitecolor")
        }
    }
    func sendChatAfterID(_ chatID: String) {
        self.viewModel.sendofferRequest(sender_id: (UserDefaultModule.shared.getUserData()?.user_id ?? ""), source_id: "\(self.itemDetails?.id ?? 0)", chat_id: chatID, message: self.descTextView.text!, offer_price: self.itemDetails?.price ?? "",Selling_option: self.sellingoptiontype, onSuccess: { (success) in
            let alert = UIAlertController(title: getLanguage["alert"] ?? "", message: getLanguage["message_send_successfully"], preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "ok", style: .default, handler: { (UIAlertAction) in
                self.dismiss(animated: true, completion: nil)
            }))
            self.confirmBtn.tintColor = UIColor(named: "whitecolor")
            self.view.isUserInteractionEnabled = true
            self.activityIndicatorView.stopAnimating()
            self.activityIndicatorView.isHidden = true
            self.present(alert, animated: true, completion: nil )
        }) { (failure) in
            self.view.isUserInteractionEnabled = false
            self.activityIndicatorView.stopAnimating()
            self.activityIndicatorView.isHidden = true
            self.confirmBtn.tintColor = UIColor(named: "whitecolor")
        }
    }

}

extension RequestCollectViewController: UITextViewDelegate {
    func textViewDidChange(_ textView: UITextView) {
        self.textViewAct(textView)
    }
    func textViewDidBeginEditing(_ textView: UITextView) {
        if textView.text == "" {
            textView.tag = 0
        }
        self.textViewAct(textView)
    }
    
    func textViewAct(_ textView: UITextView) {
        if textView.tag == 0 {
            textView.text = ""
            textView.textColor = UIColor(named: "AppTextColor") ?? .white
            textView.tag = 1
        }
        else {
            if textView.text == "" && textView.tag == 1{
                textView.text = getLanguage["request_desc"] ?? ""
                textView.tag = 0
                textView.textColor = UIColor(named: "Placeholdercolor") ?? .white
            }
            else {
                textView.textColor = UIColor(named: "AppTextColor")
            }
        }
    }
    func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
        if text.containsEmoji {
            return false
        }
        let newText = (textView.text as NSString).replacingCharacters(in: range, with: text)
        let numberOfChars = newText.count
        if text == "\n" {
            textView.endEditing(true)
            return false
        }
        else if numberOfChars > 500 {
            textView.endEditing(true)
            let alert = UIAlertController(title: getLanguage[""] ?? "", message: getLanguage["Maximum 500 Character only allowed"] ?? "", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: getLanguage["ok"], style: .cancel, handler: { (UIAlertAction) in
            }))
            self.present(alert, animated: true, completion: nil)
        }
        return numberOfChars <= 500
    }
    
}
