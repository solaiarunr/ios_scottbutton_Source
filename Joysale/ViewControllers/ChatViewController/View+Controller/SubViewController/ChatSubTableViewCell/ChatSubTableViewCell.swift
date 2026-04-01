 //
 //  ChatSubTableViewCell.swift
 //  Joysale_Swift
 //
 //  Created by Hitasoft on 01/07/20.
 //  Copyright © 2020 Hitasoft. All rights reserved.
 //

 import UIKit
 import GoogleMaps
 import GooglePlaces
 import Braintree
 import BraintreeDropIn

// import MapboxStatic
// import Mapbox

protocol cellvalueDelegate {
    func reloaddata()
}

 class ChatSubTableViewCell: UITableViewCell,BTViewControllerPresentingDelegate {

     @IBOutlet weak var gifImageView: UIImageView!
     @IBOutlet weak var languageButton: UIButton!
    @IBOutlet weak var buyNowButton: UIButton!
     @IBOutlet weak var acceptDeclineView: UIView!
     @IBOutlet weak var titleConst: NSLayoutConstraint!
     @IBOutlet weak var offerStatusLabel: UILabel!
     @IBOutlet weak var offerStatusStackView: UIStackView!
     @IBOutlet weak var widthConst: NSLayoutConstraint!
     @IBOutlet weak var offerImageView: UIImageView!
     @IBOutlet weak var declineButton: UIButton!
     @IBOutlet weak var acceptButton: UIButton!
     @IBOutlet weak var timeView: UIView!
     @IBOutlet weak var rightImageView: UIImageView!
     @IBOutlet weak var leftImageView: UIImageView!
     @IBOutlet weak var imageTimeLabel: UILabel!
     @IBOutlet weak var imageChatView: UIView!
     @IBOutlet weak var textStackView: UIStackView!
     @IBOutlet weak var chatImageView: UIImageView!
     @IBOutlet weak var priceStackview: UIStackView!
     @IBOutlet weak var timeLabel: UILabel!
     @IBOutlet weak var dateLabel: UILabel!
     @IBOutlet weak var messageLabel: UILabel!
     @IBOutlet weak var priceButton: UIButton!
     @IBOutlet weak var ResubmitBtn: UIButton!
     @IBOutlet weak var moreBtn: UIButton!
     @IBOutlet weak var listImageView: UIImageView!
     @IBOutlet weak var titleLabel: UILabel!
     @IBOutlet weak var chatView: UIView!
     @IBOutlet weak var rightView: UIView!
     @IBOutlet weak var leftView: UIView!
     @IBOutlet weak var wholeStackView: UIStackView!
     var isResubmitHidden = false
     var chat_id = ""
     let delegate = UIApplication.shared.delegate as! AppDelegate
     var stripeModel = StripeDataModel()
     var viewModel1 = ItemDetailsViewModel()
     var cSymbol:String!
     var product_id:String!
     var amount:String!
     var msg_id:String!
     var buynow_enable:String!
     var refreshChat: (() -> Void)?
     var viewModel: ChatListModel?
     var delegate1: cellvalueDelegate?

     override func awakeFromNib() {
         super.awakeFromNib()
         // Initialization code
     }
     func configUI() {

         self.titleConst.priority = .defaultLow
         self.acceptDeclineView.isHidden = true
         self.ResubmitBtn.isHidden = true
         self.titleLabel.config(color: UIColor(named: "AppTextColor"), font: UIFont(name: APP_FONT_REGULAR, size: 15), align: .left, text: "")
         self.offerStatusLabel.config(color: UIColor(named: "AppTextColor"), font: UIFont(name: APP_FONT_REGULAR, size: 15), align: .left, text: "")

         self.messageLabel.config(color: UIColor(named: "SecondaryTextColor"), font: UIFont(name: APP_FONT_REGULAR, size: 15), align: .left, text: "")
         self.priceButton.config(color: UIColor(named: "NameColor"), font: UIFont(name: APP_FONT_REGULAR, size: 15), align: .center, title: "")
         self.ResubmitBtn.config(color: UIColor.black, font: UIFont(name: APP_FONT_REGULAR, size: 11), align: .center, title: "")
         self.ResubmitBtn.setTitle("Resubmit offer", for: .normal)
         self.buyNowButton.config(color: UIColor(named: "whitecolor"), font: UIFont(name: APP_FONT_REGULAR, size: 15), align: .center, title: "instantbuy")
         self.buyNowButton.isHidden = true
         self.buyNowButton.cornerMiniumRadius()
         self.buyNowButton.backgroundColor = UIColor(named: "NameColor")

         self.chatImageView.cornerViewMiniumRadius()
         self.priceButton.cornerMiniumRadius()
         self.ResubmitBtn.cornerMiniumRadius(1)
         self.priceButton.backgroundColor = UIColor(named: "whitecolor")
         self.ResubmitBtn.backgroundColor = UIColor(named: "whitecolor")
         self.listImageView.cornerViewMiniumRadius()
         self.dateLabel.config(color: UIColor(named: "ThirdryTextColor"), font: UIFont(name: APP_FONT_REGULAR, size: 13), align: .right, text: "")
         self.timeLabel.config(color: UIColor(named: "ThirdryTextColor"), font: UIFont(name: APP_FONT_REGULAR, size: 13), align: .left, text: "")
         self.imageTimeLabel.config(color: UIColor(named: "whitecolor"), font: UIFont(name: APP_FONT_REGULAR, size: 13), align: .left, text: "")
         self.acceptButton.config(color: UIColor(named: "NameColor"), font: UIFont(name: APP_FONT_REGULAR, size: 15), align: .center, title: "accept")
         self.declineButton.config(color: UIColor(named: "AppTextColor"), font: UIFont(name: APP_FONT_REGULAR, size: 15), align: .center, title: "decline")

         self.chatView.cornerViewMiniumRadius()
         self.imageChatView.cornerViewMiniumRadius()
         self.offerStatusStackView.isHidden = true
         self.imageChatView.isHidden = true
         self.chatImageView.contentMode = .scaleAspectFill
//        self.languageButton.config(color: UIColor(named: "AppThemeColor"), font: UIFont(name: APP_FONT_REGULAR, size: 14), align: .right, title: "")
        self.languageButton.setImage(#imageLiteral(resourceName: "chat_translate-3"), for: .normal)
      }
     @objc func paymentforbraintree() {
         let request = BTDropInRequest()
         let dropInViewController = BTDropInController(authorization: self.stripeModel.client_token, request: request)
         { (controller, result, error) in
             if let error = error {
                 print("Error: \(error)")
             } else if let result = result {
                 if let nonce = result.paymentMethod?.nonce {
                     // Send nonce to your server to complete payment
                     print("Payment nonce: \(nonce)")
                     self.payAct(type: "braintree", token: nonce)

                 } else {
                     print("User cancelled payment")
                 }
             }
             controller.dismiss(animated: true, completion: nil)
         }
         
         self.delegate.window?.rootViewController?.present(dropInViewController!, animated: true, completion: nil)
     }
     func payAct(type: String, token: String) {

         self.viewModel1.charitypayment(product_id: self.product_id, payment_type: type, pay_nonce: token, currency_code: self.cSymbol, amount: self.amount,msg_id: self.msg_id, onSuccess: { (success) in

             let alert = UIAlertController(title: getLanguage["alert"] ?? "", message: (self.viewModel1.charitypaymentmodel?.message ?? ""), preferredStyle: .alert)
             if success == "true" {
                 alert.message = getLanguage["Paid_charity"] ?? "Paid_charity"
             }
             alert.addAction(UIAlertAction(title: getLanguage["ok"], style: .cancel, handler: { (UIAlertAction) in
                 self.delegate.navigationController.popViewController(animated: true)
             }))
             self.delegate.window?.rootViewController?.present(alert, animated: true, completion: nil)
         }) { (failure) in

         }
     }
     @objc func presentStripe() {
         if UserDefaultModule.shared.getAppLanguage().capitalized == "Arabic" {
             UIView.appearance().semanticContentAttribute = .forceLeftToRight
         }
         let viewModel = StripeDataViewModel()
         viewModel.getStripeDetails(amount: self.amount, currency: self.cSymbol) { (success) in
             if viewModel.stripeModel?.status != "false" {
                 guard let viewData = viewModel.stripeModel else {
                     return
                 }
                 self.stripeModel = viewData
                 self.paymentforbraintree()
             }
             else {
                 let alert = UIAlertController(title: nil, message: getLanguage["amount_too_small"] ?? "", preferredStyle: .alert)
                 alert.addAction(UIAlertAction(title: getLanguage["ok"] ?? "", style: .cancel, handler: nil))
     //                self.payButton.isUserInteractionEnabled = true
                 self.delegate.window?.rootViewController?.present(alert, animated: true, completion: nil)
             }
         } onFailure: { (failure) in
             let alert = UIAlertController(title: nil, message: getLanguage["amount_too_small"] ?? "", preferredStyle: .alert)
             alert.addAction(UIAlertAction(title: getLanguage["ok"] ?? "", style: .cancel, handler: nil))
     //            self.payButton.isUserInteractionEnabled = true
             self.delegate.window?.rootViewController?.present(alert, animated: true, completion: nil)
         }

     }
         func paymentDriver(_ driver: Any, requestsPresentationOf viewController: UIViewController) {
             self.delegate.window?.rootViewController?.present(viewController, animated: true, completion: nil)
         }
         
         func paymentDriver(_ driver: Any, requestsDismissalOf viewController: UIViewController) {
             self.delegate.window?.rootViewController?.dismiss(animated: true)
         }
     func loadOfferValue() {
         if self.offerStatusLabel.text?.contains("\(getLanguage["about"] ?? "")") ?? false {
             self.offerStatusLabel.textColor = UIColor(named: "AppThemeColor") ?? .white
             let attributedText = NSMutableAttributedString.getAttributedString(fromString: self.offerStatusLabel.text!)
             attributedText.apply(color: UIColor(named: "AppTextColor") ?? .white, subString: "\(getLanguage["about"] ?? "")")
             self.offerStatusLabel.attributedText = attributedText
         }
     }
     func loadData(chatModel: ChildChatModel) {
         self.configUI()
         self.gifImageView.isHidden = true
         self.leftView.isHidden = true
         self.rightView.isHidden = true
         self.moreBtn.isHidden = true
        self.languageButton.isHidden = true
         self.titleLabel.isHidden = true
         self.dateLabel.isHidden = false
         self.timeView.isHidden = true
         self.priceButton.isHidden = true
         self.priceStackview.isHidden = true
         self.listImageView.isHidden = true
         self.imageChatView.isHidden = true
         self.chatView.isHidden = false
         self.textStackView.isHidden = false
         self.chat_id = "\(chatModel.offerId ?? 0)"
         self.messageLabel.text = chatModel.message.message
         self.timeLabel.text = Utility.shared.timeStampWithDateFormat(timeStamp: "\(chatModel.message.chatTime ?? 0)", dateFormat: "hh:mm a")
         self.imageTimeLabel.text = self.timeLabel.text!
         self.listImageView.sd_setImage(with: URL(string: chatModel.itemImage ?? "")) { (image, error, cache, url) in
             if error != nil {
                 self.listImageView.image = #imageLiteral(resourceName: "applogo")
             }
         }
         if self.widthConst != nil {
             self.widthConst.isActive = true
             self.widthConst.constant = 0
         }
         self.titleConst.priority = .defaultLow
         if chatModel.type == "normal" || chatModel.type == ""{
             self.dateLabel.text = self.timeLabel.text!
         }
         if chatModel.type == "about" {
             if self.widthConst != nil {
                 self.widthConst.isActive = false
                
             }
             self.dateLabel.config(color: UIColor(named: "ThirdryTextColor"), font: UIFont(name: APP_FONT_REGULAR, size: 13), align: .left, text: "")
             self.timeView.isHidden = false
             self.dateLabel.text = Utility.shared.timeStampWithDateFormat(timeStamp: "\(chatModel.message.chatTime ?? 0)", dateFormat: "MMM dd, YYYY")
             self.offerStatusLabel.text = ""
             self.offerStatusLabel.text = "\(getLanguage["about"] ?? "") \(chatModel.itemTitle ?? "")"
             loadOfferValue()
             self.listImageView.isHidden = false
             self.titleLabel.isHidden = true
             self.offerStatusStackView.isHidden = false
             self.offerImageView.isHidden = true
            self.wholeStackView.alignment = .fill
         }
         else if chatModel.type == "offer" {
             self.offerStatusLabel.attributedText = nil
             self.titleConst.priority = .defaultHigh
             self.titleLabel.isHidden = false
             self.dateLabel.text = Utility.shared.timeStampWithDateFormat(timeStamp: "\(chatModel.message.chatTime ?? 0)", dateFormat: "MMM dd, YYYY")
             self.listImageView.isHidden = false
             self.priceButton.isHidden = false
             self.priceStackview.isHidden = false
             if chatModel.offerPrice == "0" || chatModel.offerPrice == "" {
                 self.priceButton.setTitle("0 \(chatModel.offerCurrency ?? "")", for: .normal)
             }else{
                 self.priceButton.setTitle(chatModel.formattedOfferPrice, for: .normal)
             }
             self.titleLabel.text = "   \(getLanguage["send_offer_req"] ?? "")  \(chatModel.itemTitle ?? "")"

             if chatModel.offerType == "sendreceive" {
                 self.titleLabel.textColor = UIColor(named: "whitecolor")
                 self.messageLabel.textColor = UIColor(named: "whitecolor")
                 self.dateLabel.textColor = UIColor(named: "whitecolor")
                 
                 if chatModel.receiver == (UserDefaultModule.shared.getUserData()?.userName ?? "") && chatModel.offerStatus != 1 && chatModel.offerStatus != 2 {
                     self.acceptDeclineView.isHidden = false
                     self.moreBtn.isHidden = true
                 }else{
                     if chatModel.offerPrice == "0" || chatModel.offerPrice == "" {
                         self.moreBtn.isHidden = true
                     }else{
                         if chatModel.resubmit_offer == "enable" {
                             self.moreBtn.isHidden = false
                         }else{
                             self.moreBtn.isHidden = true
                         }
                     }
                 }
                 
             }
             else if chatModel.offerType == "accept" && chatModel.offerStatus == 1 {
                 self.offerImageView.image = #imageLiteral(resourceName: "tick-green")
                 self.offerImageView.isHidden = false
                 self.offerStatusLabel.text = getLanguage["offer_accepted"]
                 if chatModel.buynow_enable == "true" {
                     self.buyNowButton.setTitle("Pay now", for: .normal)
                     self.product_id = chatModel.itemId
                     self.amount = chatModel.offerPrice
                     self.msg_id = "\(chatModel.offerId ?? 0)"
                     self.cSymbol = chatModel.offerCurrencyCode
                     self.buynow_enable = chatModel.buynow_enable
                     self.buyNowButton.isHidden = false
                     self.dateLabel.config(color: UIColor(named: "ThirdryTextColor"), font: UIFont(name: APP_FONT_REGULAR, size: 13), align: .left, text: "")
                 }else{
                     self.buyNowButton.isHidden = true
                 }
                 if chatModel.sender == (UserDefaultModule.shared.getUserData()?.userName ?? "") && chatModel.instantBuy == 1 && chatModel.buynowStatus == 0 && BUYNOW_MODEL_FLAG {
                     self.dateLabel.config(color: UIColor(named: "ThirdryTextColor"), font: UIFont(name: APP_FONT_REGULAR, size: 13), align: .left, text: "")
                     self.dateLabel.text = self.timeLabel.text!
//                     self.buyNowButton.isHidden = false
                 }
             }
             else if chatModel.offerType == "decline" && chatModel.offerStatus == 2 {
                 self.offerImageView.image = #imageLiteral(resourceName: "Redclose")
                 self.offerStatusLabel.text = getLanguage["offer_declined"]
             }
         }
         else if chatModel.type == "gif" {
//             self.dateLabel.text = self.timeLabel.text!
             self.dateLabel.isHidden = true
             self.imageChatView.isHidden = true
             self.gifImageView.isHidden = false
             self.chatView.isHidden = true
            self.gifImageView.contentMode = .scaleAspectFill
             self.gifImageView.sd_setImage(with: URL(string: chatModel.message.uploadImage ?? "")) { (image, error, cache, url) in
                 if error != nil {
                     self.gifImageView.image = #imageLiteral(resourceName: "applogo")
                 }
             }
         }
         else if chatModel.type == "image" {
            self.chatImageView.contentMode = .scaleAspectFill
             self.dateLabel.text = self.timeLabel.text!
             self.imageChatView.isHidden = false
             self.chatView.isHidden = true
            var imageURL = (chatModel.message.uploadImage ?? "")
            if !(chatModel.message.uploadImage ?? "").contains("http") {
                imageURL = CHAT_IMAGE_URL+imageURL
            }
             self.chatImageView.sd_setImage(with: URL(string: imageURL)) { (image, error, cache, url) in
                 if error != nil {
                     self.chatImageView.image = #imageLiteral(resourceName: "applogo")
                 }
             }
         }
         else if chatModel.type == "share_location" {
            self.dateLabel.text = self.timeLabel.text!
            self.imageChatView.isHidden = false
            self.chatView.isHidden = true
            let lat =  chatModel.message.latitude ?? ""
            let lon =  chatModel.message.longitude ?? ""
            
            /*
            let cameras = SnapshotCamera(
                lookingAtCenter: CLLocationCoordinate2D(latitude: CLLocationDegrees(lat) ?? 0, longitude: CLLocationDegrees(lon) ?? 0), zoomLevel: 12)
            
            let optioned = SnapshotOptions(styleURL: MGLStyle.streetsStyleURL, camera: cameras, size: CGSize(width: self.chatImageView.frame.width, height: self.chatImageView.frame.height))
            let markerOverlay = Marker(
                coordinate: CLLocationCoordinate2D(latitude: CLLocationDegrees(lat) ?? 0, longitude: CLLocationDegrees(lon) ?? 0),
                size: .medium,
                iconName: "cafe"
            )
            optioned.overlays = [markerOverlay]
            
            let snapshots = Snapshot(options: optioned, accessToken: MAPBOXACCESSTOKEN)
            chatImageView.image = snapshots.image
             */
  
            let url = "https://maps.google.com/maps/api/staticmap?markers=color:red|\(chatModel.message.latitude ?? ""),\(chatModel.message.longitude ?? "")" + "&zoom=15&size=\(Int(self.chatImageView.frame.width))x\(Int(self.chatImageView.frame.height))&maptype=roadmap&key=\(GOOGLE_API_KEY)&sensor=false.jpg"
            print("mapURL \(url)")
            let urlString = url.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
            self.chatImageView.sd_setImage(with: URL(string: urlString)) { (image, error, cache, url) in
                if error != nil {
                    self.chatImageView.image = #imageLiteral(resourceName: "applogo")
                }
            }
   
            self.chatImageView.contentMode = .scaleToFill
            
            
         }
         if chatModel.type == "offer" {
             self.chatView.backgroundColor = UIColor(named: "NameColor")
             self.rightImageView.tintColor = UIColor(named: "NameColor")
             self.imageChatView.backgroundColor = UIColor(named: "NameColor")
             self.leftImageView.tintColor = UIColor(named: "NameColor")
             if (chatModel.offerStatus == 1 && chatModel.offerType == "accept") || (chatModel.offerStatus == 2 && chatModel.offerType == "decline"){
                 if self.widthConst != nil {
                     self.widthConst.isActive = true
                     self.widthConst.constant = -50
                 }
                 
                 self.titleLabel.isHidden = true
                 self.leftImageView.tintColor = UIColor(named: "whitecolor")
                 self.chatView.backgroundColor = UIColor(named: "whitecolor")
                 self.imageChatView.backgroundColor = UIColor(named: "whitecolor")
                 self.wholeStackView.alignment = .center
                 self.offerStatusStackView.isHidden = false
                 self.priceButton.isHidden = true
                 self.priceStackview.isHidden = true
                 self.messageLabel.text = (self.priceButton.currentTitle ?? "")
             }
             else if chatModel.sender == (UserDefaultModule.shared.getUserData()?.userName ?? "") {
                 self.wholeStackView.alignment = .trailing
                 self.rightView.isHidden = false
                 if chatModel.receiver == (UserDefaultModule.shared.getUserData()?.userName ?? "") && chatModel.offerStatus != 1 && chatModel.offerStatus != 2 {
                     self.moreBtn.isHidden = true
                 }else{
                     if chatModel.offerPrice == "0" || chatModel.offerPrice == "" {
                         self.moreBtn.isHidden = true
                     }else{
                         if chatModel.resubmit_offer == "enable" {
                             self.moreBtn.isHidden = false
                         }else{
                             self.moreBtn.isHidden = true
                         }
                     }
                 }
                 self.languageButton.isHidden = true
             }
             else {
                 self.wholeStackView.alignment = .leading
                 self.leftView.isHidden = false
                 self.moreBtn.isHidden = true
                 self.languageButton.isHidden = false
             }
            
         }
         else if chatModel.sender == (UserDefaultModule.shared.getUserData()?.userName ?? "") && chatModel.type != "about" {
             self.wholeStackView.alignment = .trailing
             self.rightView.isHidden = false
            self.languageButton.isHidden = true
              self.chatView.backgroundColor = UIColor(named: "declineColor")
             self.rightImageView.tintColor = UIColor(named: "declineColor")
             self.imageChatView.backgroundColor = UIColor(named: "declineColor")
         }
         else if chatModel.type != "about" {
             self.leftView.isHidden = false
             self.leftImageView.tintColor = UIColor(named: "whitecolor")
            self.languageButton.isHidden = false
             self.chatView.backgroundColor = UIColor(named: "whitecolor")
             self.imageChatView.backgroundColor = UIColor(named: "whitecolor")
             self.wholeStackView.alignment = .leading
         }
         else if chatModel.sender != (UserDefaultModule.shared.getUserData()?.userName ?? "") && chatModel.type == "about" {
            self.languageButton.isHidden = false
            self.chatView.backgroundColor = UIColor(named: "whitecolor")
            self.wholeStackView.alignment = .fill
         }
         else {
             self.chatView.backgroundColor = UIColor(named: "whitecolor")
             self.wholeStackView.alignment = .fill
         }
         if chatModel.type == "gif" {
             self.leftImageView.tintColor = .clear
             self.rightImageView.tintColor = .clear
             self.imageChatView.backgroundColor = .clear
         }
     }
    
     @IBAction func BuynowBtn_Act(_ sender: UIButton) {
         if self.buynow_enable == "true"{
             self.presentStripe()
         }else{
             
         }
     }
     @IBAction func ResubmitBtn_Act(_ sender: UIButton) {
         let pageObj = ExchangeOfferViewController()
         pageObj.isformChatPage = true
         pageObj.chatReloadDelegate = self
         pageObj.chat_id = self.chat_id
         pageObj.modalPresentationStyle = .overCurrentContext
         pageObj.modalTransitionStyle = .crossDissolve
         self.delegate.window?.rootViewController?.present(pageObj, animated: true, completion: nil)
     }
     
     @IBAction func moreBtn_Act(_ sender: UIButton) {
         isResubmitHidden.toggle()
         
         if isResubmitHidden {
             // Hide the view
             self.ResubmitBtn.isHidden = true
         } else {
             // Show the view
             self.ResubmitBtn.isHidden = false
         }
     }
     
    @IBAction func languageButtonAct(_ sender: UIButton) {
        /*
        print("ChatTranslationTapped")
        SwiftGoogleTranslate.shared.translate(msg: self.messageLabel.text ?? "", callback: { translatedTxt in
            DispatchQueue.main.async {
                print("instanttranslatedtext \(translatedTxt)")
                self.messageLabel.text = translatedTxt
                self.refreshChat!()
            }
        })
         */
    }
    override func setSelected(_ selected: Bool, animated: Bool) {
         super.setSelected(selected, animated: animated)

         // Configure the view for the selected state
     }
 }

extension ChatSubTableViewCell: chatReloadDelegate{
    func loadData() {
        self.delegate1?.reloaddata()
    }
    
}
