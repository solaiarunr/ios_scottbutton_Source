//
//  advertiseWithusViewController.swift
//  Joysale
//
//  Created by HTS-Air on 16/02/24.
//

import UIKit
import Photos

class advertiseWithusViewController: UIViewController {
        
    @IBOutlet weak var downloadBtn: UIButton!
    @IBOutlet weak var descLbl: UILabel!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var documentPreView: UIImageView!

    @IBOutlet weak var loader: UIActivityIndicatorView!
    var viewModel = AdvertiseViewModel()
    var documentUrl = ""

    override func viewDidLoad() {
        super.viewDidLoad()
        self.config()
        self.loader.isHidden = true
        // Do any additional setup after loading the view.
    }
    @IBAction func downloadBtn_Act(_ sender: Any) {
        // Example usage
        self.loader.isHidden = false
        self.loader.startAnimating()
        if let imageURL = URL(string: documentUrl) {
            downloadImage(from: imageURL) { image in
                if let image = image {
                    self.saveImageToGallery(image: image)
                    DispatchQueue.main.async {
                        self.loader.stopAnimating()
                        self.loader.isHidden = true
                        let alert = UIAlertController(title: nil, message: getLanguage["saved"] ?? "", preferredStyle: .alert)
                        alert.addAction(UIAlertAction(title: getLanguage["ok"] ?? "", style: .default, handler: { (UIAlertAction) in
                            self.navigationController?.popViewController(animated: true)
                        }))
                        self.present(alert, animated: true, completion: nil)
                    }
                } else {
                    print("Failed to download or create image")
                }
            }
        } else {
            print("Invalid URL")
        }
        
    }

    func downloadImage(from url: URL, completion: @escaping (UIImage?) -> Void) {
        URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data, error == nil else {
                print("Failed to download image: \(error?.localizedDescription ?? "Unknown error")")
                completion(nil)
                return
            }
            
            guard let image = UIImage(data: data) else {
                print("Failed to create UIImage from data")
                completion(nil)
                return
            }
            
            completion(image)
        }.resume()
    }
    func saveImageToGallery(image: UIImage) {
        PHPhotoLibrary.shared().performChanges({
            PHAssetChangeRequest.creationRequestForAsset(from: image)
        }) { success, error in
            if success {
                print("Image saved to gallery successfully")

            } else {
                print("Error saving image to gallery: \(error?.localizedDescription ?? "Unknown error")")
            }
        }
    }


    func avertiseWithus() {
        self.viewModel.avertiseWithus(onSuccess: { (success) in
            print(success)
            self.documentUrl = self.viewModel.subresult?.result.document_url ?? ""
            self.descLbl.text = self.viewModel.subresult?.result.description
            self.downloadBtn.isUserInteractionEnabled = true
        }) { (failure) in

        }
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
 

    func config(){
        self.downloadBtn.isUserInteractionEnabled = false
        self.avertiseWithus()
        self.navigationController?.customNavigationBarView(title: "Advertise with us", fColor: "whitecolor", fontName: UIFont(name: APP_FONT_REGULAR, size: 20), vc: self)
        self.navigationController?.customRightBarButtonView(title: "", fColor: "whitecolor", fontName: UIFont(name: APP_FONT_REGULAR, size: 18), imageName: "detail_back", isLeft: true, vc: self, transparantView: false)
        
    }
    

}


