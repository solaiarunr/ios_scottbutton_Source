//
//  DonateToBuyViewController.swift
//  Joysale
//
//  Created by HTS-Air on 05/02/24.
//

import UIKit
import DropDown

class DonateToBuyViewController: UIViewController {

    let dropDown = DropDown()
    var itemDetails: ItemModel?
    var viewModel = ItemDetailsViewModel()

    @IBOutlet weak var priceLbl: UILabel!
    @IBOutlet weak var DescLbl: UILabel!
    @IBOutlet weak var amountTextField: UITextField!
    @IBOutlet weak var descTextView: UITextView!
    @IBOutlet weak var confirmBtn: UIButton!
    @IBOutlet weak var currencyBtn: UIButton!
    @IBOutlet weak var closeBtn: UIButton!
    @IBOutlet weak var popupView: UIView!
    @IBOutlet weak var currencyBgView: UIView!
    @IBOutlet weak var aboutImgView: UIImageView!
    let delegate = UIApplication.shared.delegate as! AppDelegate

    @IBOutlet weak var activityIndicatorView: UIActivityIndicatorView!
    var titletype = ""
    var desc = ""
    override func viewDidLoad() {
        super.viewDidLoad()
        self.view.addSubview(indicatorView)
        self.configUI()
        
        activityIndicatorView.isHidden = true
        self.amountTextField.delegate = self
        self.descTextView.delegate = self
        self.amountTextField.textColor = .black
        // Set the initial placeholder text
        descTextView.text = "Thank you for committing yourself to Purchasing this item if you wish to send an additional message to the seller you can type it in here: "
        descTextView.textColor = UIColor.lightGray
        descTextView.setLeftPadding3()
        descTextView.layer.borderWidth = 1.0
        if #available(iOS 13.0, *) {
            descTextView.layer.borderColor = UIColor.systemGray6.cgColor
        } else {
            // Fallback on earlier versions
        }
        
        let attributedString = NSMutableAttributedString(string: "Ask price ")
        let attributesBlack: [NSAttributedString.Key: Any] = [.foregroundColor: UIColor(named: "AppTextColor") ?? ""]
        let attributesGreen: [NSAttributedString.Key: Any] = [.foregroundColor: UIColor(named: "AppThemeColor") ?? ""]
        let attributedStringGreen = NSAttributedString(string: self.itemDetails?.formattedPrice ?? "", attributes: attributesGreen)
        attributedString.append(attributedStringGreen)
        priceLbl.attributedText = attributedString
        descTextView.layer.cornerRadius = 5.0
        popupView.layer.cornerRadius = 5.0
//        currencyBtn.layer.cornerRadius = 5.0
//        confirmBtn.layer.cornerRadius = 5.0
        self.currencyBtn.setTitle("\(self.itemDetails?.currency_symbol ?? "$")", for: .normal)
        // Do any additional setup after loading the view.
    }
        
    override var preferredStatusBarStyle: UIStatusBarStyle {
          return .lightContent
    }
    
    func configUI() {
        self.amountTextField.config(color: UIColor(named: "AppTextColor"), align: .left, placeHolder: "type_your_offer", font: UIFont(name: APP_FONT_REGULAR, size: 15), placeHolder_color: "Placeholdercolor")
        self.descTextView.config(color: UIColor(named: "Placeholdercolor") ?? .white, font: UIFont(name: APP_FONT_REGULAR, size: 15), align: .left, text: "request_desc")
        self.confirmBtn.cornerViewMiniumRadius()
        self.confirmBtn.layer.maskedCorners = [.layerMinXMaxYCorner,.layerMaxXMaxYCorner]
        self.confirmBtn.layer.cornerRadius = 6
        self.descTextView.textContainerInset = UIEdgeInsets.zero
        self.descTextView.textContainer.lineFragmentPadding = 0
        self.view.isUserInteractionEnabled = true
        
        if #available(iOS 13.0, *) {
            currencyBgView.updateborder(color: .systemGray3, borderWidth: 1, radius: 6)
        } else {
            currencyBgView.updateborder(color: .systemGray, borderWidth: 1, radius: 6)
            // Fallback on earlier versions
        }
        let tapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(imageTapped))
        aboutImgView.isUserInteractionEnabled = true
        aboutImgView.addGestureRecognizer(tapGestureRecognizer)

        ADMIN_VIEW_MODEL.getsellingDetails(type: "charity", onSuccess: { (success) in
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
        self.viewModel.sendofferRequest(sender_id: (UserDefaultModule.shared.getUserData()?.user_id ?? ""), source_id: "\(self.itemDetails?.id ?? 0)", chat_id: chatID, message: self.descTextView.text!, offer_price: self.amountTextField.text!,Selling_option: "charity", onSuccess: { (success) in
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
   
    @IBAction func closeBtn_Act(_ sender: Any) {
        self.dismiss(animated: true)
    }
    
    @IBAction func confirmBtn_Act(_ sender: Any) {
        let alert = UIAlertController(title: getLanguage["alert"] ?? "", message: "Should not be Empty, Please Enter some text", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: getLanguage["ok"] ?? "", style: .cancel, handler: nil))
        self.descTextView.endEditing(true)
        if amountTextField.text == "" {
            alert.message = getLanguage["price should not be empty"] ?? ""
            self.present(alert, animated: true, completion: nil)
        }
        else if (Float(self.amountTextField.text!) ?? 0) == 0 {
            alert.message = getLanguage["entervalidprice"] ?? ""
            self.present(alert, animated: true, completion: nil)
        }
        else if (Float(self.amountTextField.text!) ?? 0) > (Float(self.itemDetails?.price ?? "0") ?? 0) {
            alert.message = getLanguage["Offer price should less than product price"] ?? ""
            self.present(alert, animated: true, completion: nil)
        }
        else if (Float(self.amountTextField.text!) ?? 0) == (Float(self.itemDetails?.price ?? "0") ?? 0){
            alert.message = getLanguage["offer price should not same"] ?? ""
            self.present(alert, animated: true, completion: nil)
        }
        else if self.descTextView.tag == 0 || self.descTextView.text == "" {
            alert.message = getLanguage["Should not be Empty, Please Enter some text"] ?? ""
            self.present(alert, animated: true, completion: nil)
        }
            
        else {
            self.getChatIdValue()
        }
    }
    
    @IBAction func currencyBtn_Act(_ sender: UIButton) {
        if sender.tag == 0 {
            dropDown.anchorView = sender
            dropDown.bottomOffset = CGPoint(x: 0, y:(dropDown.anchorView?.plainView.bounds.height)!)
            dropDown.width = 100
            dropDown.semanticContentAttribute = .unspecified
            dropDown.dataSource = ADMIN_VIEW_MODEL.productBeforeModel?.result.currency.map({$0.symbol}) ?? [String]()
            dropDown.selectionAction = { [unowned self] (index: Int, item: String) in
                ADD_EDIT_ITEM_MODEL.currency = "\(ADMIN_VIEW_MODEL.productBeforeModel?.result.currency[index].symbol ?? "")"
                let text = "The price is AUD-$50"
                let pattern = "\\p{Sc}" // This matches $
                var currencySymbols = ""
                if let regex = try? NSRegularExpression(pattern: pattern, options: []) {
                    let matches = regex.matches(in: text, options: [], range: NSRange(location: 0, length: text.utf16.count))
                    for match in matches {
                        if let range = Range(match.range, in: text) {
                            let currencySymbol = text[range]
                            currencySymbols += currencySymbol
                        }
                    }
                }
  
                currencyBtn.setTitle(currencySymbols, for: .normal)
                       
//                currencyBtn.setTitle(item, for: .normal)
            }
            dropDown.show()
        }
        else {
            dropDown.hide()
        }
    }
   

}




extension DonateToBuyViewController: UITextFieldDelegate {
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        if string.containsEmoji {
            return false
        }
        let amountString: NSString = textField.text! as NSString
        let newString: NSString = amountString.replacingCharacters(in: range, with: string) as NSString
        let regex = "\\d{0,\(ADMIN_VIEW_MODEL.adminModel?.result.priceRange.beforeDecimalNotation ?? "5")}(\\.\\d{0,\(ADMIN_VIEW_MODEL.adminModel?.result.priceRange.afterDecimalNotation ?? "2")})?"
        
        let predicate = NSPredicate(format: "SELF MATCHES %@", regex)
        let allowedCharacters = CharacterSet(charactersIn:".0123456789")//Here change this characters based on your requirement
        let characterSet = CharacterSet(charactersIn: string)
        
        return predicate.evaluate(with:newString) && allowedCharacters.isSuperset(of: characterSet)
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
         // Dismiss the keyboard when the Return key is pressed
         textField.resignFirstResponder()
         return true
     }
}


extension DonateToBuyViewController: UITextViewDelegate {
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
