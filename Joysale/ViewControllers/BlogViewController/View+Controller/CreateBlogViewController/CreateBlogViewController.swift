//
//  CreateBlogViewController.swift
//  Joysale
//
//  Created by HTS-Air on 08/02/24.
//

import UIKit

class CreateBlogViewController: UIViewController, UIImagePickerControllerDelegate, UINavigationControllerDelegate, UIDocumentPickerDelegate, UITextViewDelegate, UITextFieldDelegate{
    
    @IBOutlet weak var NameTF: UITextField!
    @IBOutlet weak var EmailTF: UITextField!
    @IBOutlet weak var PhoneTF: UITextField!
    @IBOutlet weak var UrlTF: UITextField!
    @IBOutlet weak var ContentTxtView: UITextView!
    @IBOutlet weak var DescLbl: UILabel!
    @IBOutlet weak var NoteLbl: UILabel!
    @IBOutlet weak var UploadBtn: UIButton!
    @IBOutlet weak var SubmitBtn: UIButton!
    @IBOutlet weak var MediaBtn: UIButton!
    @IBOutlet weak var FileBtn: UIButton!
    @IBOutlet weak var FileLbl: UILabel!

    var filetype = ""
    var fileUrlName = ""
    var viewModel = BlogViewModel()

    override func viewDidLoad() {
        super.viewDidLoad()
        self.configUI()
        // Do any additional setup after loading the view.
    }

    @IBAction func filetype_Act(_ sender: UIButton) {
        
        if sender.tag == 0 { // Media button tapped
            self.filetype = "media"
            self.MediaBtn.setImage(UIImage(named: "Radio_on.imageset"), for: .normal)
            self.FileBtn.setImage(UIImage(named: "Radio_off.imageset"), for: .normal)
        } else if sender.tag == 1 { // File button tapped
            self.filetype = "file"
            self.FileBtn.setImage(UIImage(named: "Radio_on.imageset"), for: .normal)
            self.MediaBtn.setImage(UIImage(named: "Radio_off.imageset"), for: .normal)

        }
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
              textView.text = "Blog Content"
              textView.textColor = UIColor.lightGray
          }
      }
    func isValidYouTubeLink(givenString: String) -> Bool {
            
            let youtubeRegex = "(http(s)?:\\/\\/)?(www\\.|m\\.)?youtu(be\\.com|\\.be)(\\/watch\\?([&=a-z]{0,})(v=[\\d\\w]{1,}).+|\\/[\\d\\w]{1,})"
            let youtubeCheckResult = NSPredicate(format: "SELF MATCHES %@", youtubeRegex)
            return youtubeCheckResult.evaluate(with: givenString)

        }
    
    func isValidYouTubeLinkNew(givenString: String) -> Bool {
        let pattern = #"^(https?:\/\/)?(www\.)?(youtube\.com|youtu\.be)\/.*"#
        return NSPredicate(format: "SELF MATCHES %@", pattern).evaluate(with: givenString)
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
    func showAlert2(message: String) {
        let alert = UIAlertController(title: "Alert", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: getLanguage["ok"], style: .default, handler: { (UIAlertAction) in
            self.navigationController?.popViewController(animated: true)
        }))
        present(alert, animated: true, completion: nil)
    }
    @IBAction func submitBtn_Act(_ sender: Any) {
        if self.NameTF.text == "" || self.EmailTF.text == "" || self.PhoneTF.text == "" || self.ContentTxtView.text == "" || self.fileUrlName == "" {
            showAlert(message: "please fill all the fields")
        }else{
            if isValidEmail(self.EmailTF.text ?? "") {
                // Call your function with the provided data
                if self.UrlTF.text != "" {
                    if !self.isValidYouTubeLinkNew(givenString: self.UrlTF.text ?? "") {
                        showAlert(message: "please enter the valid url")
                    }else{
                        self.viewModel.CreateBlog(name: self.NameTF.text ?? "", Email: self.EmailTF.text ?? "", user_id: (UserDefaultModule.shared.getUserData()?.user_id ?? ""), phone_number: self.PhoneTF.text ?? "", blog_content: self.ContentTxtView.text ?? "", youtube_url: self.UrlTF.text ?? "", uploaded_url: self.fileUrlName, onSuccess: { (success) in
                            print(success)
                            self.showAlert2(message: "Blog Created Sucessfully")
                        }) { (failure) in
                            
                        }
                    }
                }else{
                    self.viewModel.CreateBlog(name: self.NameTF.text ?? "", Email: self.EmailTF.text ?? "", user_id: (UserDefaultModule.shared.getUserData()?.user_id ?? ""), phone_number: self.PhoneTF.text ?? "", blog_content: self.ContentTxtView.text ?? "", youtube_url: self.UrlTF.text ?? "", uploaded_url: self.fileUrlName, onSuccess: { (success) in
                        print(success)
                        self.showAlert2(message: "Blog Created Sucessfully")
                    }) { (failure) in
                        
                    }
                }
            } else {
                // Show an alert or handle the case where the email is invalid
                showAlert(message: "Please enter a valid email.")
            }
            
        }
    }
    
    @IBAction func uploadBtn_Act(_ sender: Any) {
        
        if filetype == "media" {
            let imagePickerController = UIImagePickerController()
            imagePickerController.sourceType = .photoLibrary
            imagePickerController.delegate = self
            present(imagePickerController, animated: true, completion: nil)
        }else{
            let documentPicker = UIDocumentPickerViewController(documentTypes: ["com.adobe.pdf", "org.openxmlformats.wordprocessingml.document", "com.microsoft.word.doc"], in: .import)
            documentPicker.delegate = self
            documentPicker.allowsMultipleSelection = false
            present(documentPicker, animated: true, completion: nil)
        }
    }
    func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
          guard let selectedFileURL = urls.first else {
              print("No file selected")
              return
          }
        let fileType = selectedFileURL.pathExtension
        var filetype = ""
            // Now you have the file type, you can use it for further processing
            print("Selected file type: \(fileType)")

            // Depending on the file type, you can perform different actions
            switch fileType.lowercased() {
            case "pdf": 
                filetype = "pdf"
                break
                // Handle PDF file
            case "doc", "docx": 
                filetype = "docx"
                break
                // Handle DOC or DOCX file
            default:
                // Handle other file types if needed
                print("Unsupported file type")
            }
        guard let pdfData = try? Data(contentsOf: selectedFileURL) else {
            print("Failed to read PDF file")
            return
        }

        CallParsingFunction().uploadFile(url: UPLOAD_File, fileType: filetype, fileData: pdfData, onSuccess: { (success) in
            print(success)
            
            print("\(success["file_url"].stringValue)")

            self.FileLbl.isHidden = false
            self.FileLbl.text = success["name"].stringValue
            self.fileUrlName = success["file_url"].stringValue
            
        }) { (failure) in
            
        }

          // Process the selected file URL (e.g., upload it, display it, etc.)
        print("Selected file URL: \(selectedFileURL)")
      }
      
      func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
          // Handle cancellation
          print("Document picker was cancelled")
      }
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        if let pickedImage = info[UIImagePickerController.InfoKey.originalImage] as? UIImage {
            // Do something with the picked image
            // For example, display it in an image view
            // imageView.image = pickedImage
            CallParsingFunction().uploadImage(url: UPLOAD_File, type: "jpg", image: pickedImage, onSuccess: { (success) in
                print(success)

                print("\(success["file_url"].stringValue)")
                self.FileLbl.isHidden = false
                self.FileLbl.text = success["name"].stringValue
                self.fileUrlName = success["file_url"].stringValue

            }) { (failure) in
                
            }
            
            // Dismiss the image picker
            picker.dismiss(animated: true, completion: nil)
        }
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        // Dismiss the image picker if the user cancels
        picker.dismiss(animated: true, completion: nil)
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
        self.navigationController?.customNavigationBarView(title: "Submit your own Article", fColor: "whitecolor", fontName: UIFont(name: APP_FONT_REGULAR, size: 20), vc: self)
        self.navigationController?.customRightBarButtonView(title: "", fColor: "whitecolor", fontName: UIFont(name: APP_FONT_REGULAR, size: 18), imageName: "detail_back", isLeft: true, vc: self, transparantView: false)
        self.NameTF.setLeftPadding2()
        self.EmailTF.setLeftPadding2()
        self.PhoneTF.setLeftPadding2()
        self.UrlTF.setLeftPadding2()
        self.UploadBtn.setBorder(color: UIColor(named: "AppThemeColor"))
        self.filetype = "media"
        self.FileLbl.isHidden = true
        NameTF.delegate = self
        EmailTF.delegate = self
        PhoneTF.delegate = self
        UrlTF.delegate = self
        ContentTxtView.delegate = self
        ContentTxtView.text = "Blog Content"
        ContentTxtView.textColor = UIColor.lightGray

    }

}
