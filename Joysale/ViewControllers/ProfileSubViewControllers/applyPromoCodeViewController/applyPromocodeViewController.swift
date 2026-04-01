//
//  applyPromocodeViewController.swift
//  Joysale
//
//  Created by HTS-Air on 08/02/24.
//

import UIKit

class applyPromocodeViewController: UIViewController, UITextFieldDelegate{
    
    @IBOutlet weak var promocodetitleLbl: UILabel!
    @IBOutlet weak var promoCodeTF: FloatingTF!
    @IBOutlet weak var submitBtn: UIButton!
    var viewModel = ProfileViewModel()
    let delegate = UIApplication.shared.delegate as! AppDelegate

    override func viewDidLoad() {
        super.viewDidLoad()
        self.submitBtn.cornerRoundRadius()
        promoCodeTF.delegate = self
        // Do any additional setup after loading the view.
    }
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
    }
    func showAlert(message: String) {
        let alert = UIAlertController(title: "Alert", message: message, preferredStyle: .alert)
        let okAction = UIAlertAction(title: "OK", style: .default, handler: nil)
        alert.addAction(okAction)
        present(alert, animated: true, completion: nil)
    }
    func showAlert1(message: String) {
        let alert = UIAlertController(title: "Alert", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: getLanguage["ok"], style: .default, handler: { (UIAlertAction) in
            let pageObj = SubcriptionDetailPage()
            pageObj.isbacktotab = true
            self.delegate.navigationController.pushViewController(pageObj, animated: true)
        }))
        present(alert, animated: true, completion: nil)
    }
    @IBAction func submitBtn_Act(_ sender: Any) {
        
        if promoCodeTF.text?.count ?? 0 > 0 {
            self.viewModel.applyPromoCode(user_id: UserDefaultModule.shared.getUserData()?.user_id ?? "", promo_code: promoCodeTF.text ?? "", onSuccess: { (success) in
                if self.viewModel.applyPromoModel?.status == "true" {
                    self.showAlert1(message: "Promo code Applied Sucessfully")
                }else{
                    self.showAlert(message: "Available post are here. subscription plan already applied")
                }
            }) { (failure) in
                self.showAlert(message: "Promo code Not Valied")
            }
        }else{
            self.showAlert(message: "Please enter Promo code")
        }
    }
    
}
