//
//  ViewCharityViewController.swift
//  Joysale
//
//  Created by HTS-Air on 08/02/24.
//

import UIKit

class ViewCharityViewController: UIViewController {
    
    @IBOutlet weak var ImgView: UIImageView!
    @IBOutlet weak var ContentView: UIView!
    @IBOutlet weak var TitleLbl: UILabel!
    @IBOutlet weak var PostByLbl: UILabel!
    @IBOutlet weak var DateLbl: UILabel!
    @IBOutlet weak var DesLbl: UILabel!
    @IBOutlet weak var HeadingLbl: UILabel!

    @IBOutlet weak var backBtn: UIButton!
    
    var selectedIndex = Int()
    let dateformatter = DateFormatter()
    var viewModel = CharityViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.config()
        // Do any additional setup after loading the view.
    }
    
    func config(){
        
        self.HeadingLbl.text = self.viewModel.CharityresultModel?.result.charity_details[selectedIndex].title
        self.TitleLbl.text = self.viewModel.CharityresultModel?.result.charity_details[selectedIndex].title
        self.DesLbl.attributedText = NSAttributedString(string: (self.viewModel.CharityresultModel?.result.charity_details[selectedIndex].content ?? "").html2String)
        self.ImgView.sd_setImage(with: URL(string: self.viewModel.CharityresultModel?.result.charity_details[selectedIndex].image ?? ""), placeholderImage: #imageLiteral(resourceName: "applogo") , completed: nil)
        
//        if let timestamp = self.viewModel.CharityresultModel?.result.charity_details[selectedIndex].date {
//            let date = Date(timeIntervalSince1970: TimeInterval(timestamp) ?? 0)
//            // Use 'date' here
//            dateformatter.dateFormat = "yyyy-MM-dd"
//            self.DateLbl.text = dateformatter.string(from: date)
//        }
        self.backBtn.isHidden = true
        self.HeadingLbl.isHidden = true
        self.navigationController?.customNavigationBarView(title: "\(self.viewModel.CharityresultModel?.result.charity_details[selectedIndex].title ?? "")", fColor: "whitecolor", fontName: UIFont(name: APP_FONT_REGULAR, size: 20), vc: self)
        self.navigationController?.customRightBarButtonView(title: "", fColor: "whitecolor", fontName: UIFont(name: APP_FONT_REGULAR, size: 18), imageName: "detail_back", isLeft: true, vc: self, transparantView: false)

//        self.ContentView.viewRadius(radius: 15)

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

    @IBAction func backBtn_Act(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }


    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
