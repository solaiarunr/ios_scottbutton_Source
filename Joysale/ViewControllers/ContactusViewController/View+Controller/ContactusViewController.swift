//
//  ContactusViewController.swift
//  Joysale
//
//  Created by HTS-Air on 13/02/24.
//

import UIKit

class ContactusViewController: UIViewController, UITextViewDelegate, UITextFieldDelegate {
    
    @IBOutlet weak var BaseView: UIView!
    
    @IBOutlet weak var SubmitBtn: UIButton!
        
    @IBOutlet weak var TitleTextField: UITextField!
    
    @IBOutlet weak var phoneTextField: UITextField!
    
    @IBOutlet weak var DescView: UITextView!
    @IBOutlet weak var EmailTextField: UITextField!
    
    @IBOutlet weak var DescTextView: UITextView!
    var viewModel = ContactusViewModel()

    override func viewDidLoad() {
        super.viewDidLoad()
        self.configUI()
        // Do any additional setup after loading the view.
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
        self.navigationController?.customNavigationBarView(title: "contact_us", fColor: "whitecolor", fontName: UIFont(name: APP_FONT_REGULAR, size: 20), vc: self)
        self.navigationController?.customRightBarButtonView(title: "", fColor: "whitecolor", fontName: UIFont(name: APP_FONT_REGULAR, size: 18), imageName: "detail_back", isLeft: true, vc: self, transparantView: false)
        self.TitleTextField.config(color: UIColor.lightGray, align: .left, placeHolder: "title", font: UIFont(name: APP_FONT_REGULAR,size: 14))
        self.EmailTextField.config(color: UIColor.lightGray, align: .left, placeHolder: "email", font: UIFont(name: APP_FONT_REGULAR, size: 14))
        self.phoneTextField.config(color: UIColor.lightGray, align: .left, placeHolder: "phone", font: UIFont(name: APP_FONT_REGULAR, size: 14))
        self.TitleTextField.setLeftPadding2()
        self.EmailTextField.setLeftPadding2()
        self.phoneTextField.setLeftPadding2()
        self.DescTextView.setLeftPadding3()
        self.TitleTextField.textColor = .black
        self.EmailTextField.textColor = .black
        self.phoneTextField.textColor = .black
        // Set the initial placeholder text
        TitleTextField.delegate = self
        EmailTextField.delegate = self
        DescTextView.text = "Description"
        DescTextView.textColor = UIColor.lightGray
        DescTextView.delegate = self
        
        
    }
    func textViewDidBeginEditing(_ textView: UITextView) {
          // Clear the placeholder when the user starts typing
          if textView.textColor == UIColor.lightGray {
              textView.text = nil
              textView.textColor = UIColor.black
          }
      }

      func textViewDidEndEditing(_ textView: UITextView) {
          // Set the placeholder text again if the text view is empty
          if textView.text.isEmpty {
              textView.text = "Description"
              textView.textColor = UIColor.lightGray
          }
      }
    func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
        // Dismiss the keyboard when the Return key is pressed
        if text == "\n" {
            textView.resignFirstResponder()
            return false
        }
        let currentText = textView.text as NSString
        let newText = currentText.replacingCharacters(in: range, with: text)
        return newText.count <= 250
    }
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
         // Dismiss the keyboard when the Return key is pressed
         textField.resignFirstResponder()
         return true
     }
    @IBAction func SubmitBtn_Act(_ sender: Any) {
        
        // Check if name, email, and description are not empty
        guard let title = TitleTextField.text, !title.isEmpty,
              let email = EmailTextField.text, !email.isEmpty,
              let phone = phoneTextField.text, !phone.isEmpty,
              let description = DescTextView.text, !description.isEmpty else {
            // Show an alert or handle the case where one or more fields are empty
            if DescTextView.text != "Description" {
                showAlert(message: "Please fill in all fields.")
            }
            return
        }
        
        // Check if the email is valid
        if isValidEmail(email) {
            // Call your function with the provided data
            contactusFunction(title: title, email: email, description: description, phone_num: phone)
        } else {
            // Show an alert or handle the case where the email is invalid
            showAlert(message: "Please enter a valid email.")
        }
    }

    func isValidEmail(_ email: String) -> Bool {
        // Simple email validation using regular expression
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
        let emailPredicate = NSPredicate(format: "SELF MATCHES %@", emailRegex)
        return emailPredicate.evaluate(with: email)
    }
    
    func showAlert(message: String) {
        let alert = UIAlertController(title: "Alert", message: message, preferredStyle: .alert)
        let okAction = UIAlertAction(title: "OK", style: .default, handler: nil)
        alert.addAction(okAction)
        present(alert, animated: true, completion: nil)
    }
    
    func contactusFunction(title: String, email: String, description: String, phone_num: String) {
        // Your function implementation
        print("Name: \(title), Email: \(email), Description: \(description)")
        self.viewModel.getContactusData(title: title, email: email, user_id: (UserDefaultModule.shared.getUserData()?.user_id ?? ""), description: description, phone_number: phone_num, onSuccess: { (success) in
            print(success)
            self.showAlert(message: "Message send Sucessfully")
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                self.navigationController?.popViewController(animated: true)
            }
        }) { (failure) in

        }
    }
    
}
