//
//  ViewBlogVC.swift
//  Joysale
//
//  Created by HTS-Air on 08/02/24.
//

import UIKit
import YoutubePlayer_in_WKWebView

class ViewBlogVC: UIViewController {
    @IBOutlet weak var ImgView: UIImageView!
    @IBOutlet weak var ContentView: UIView!
    @IBOutlet weak var YoutubeView: WKYTPlayerView!
    @IBOutlet weak var TitleLbl: UILabel!
    @IBOutlet weak var PostByLbl: UILabel!
    @IBOutlet weak var DateLbl: UILabel!
    @IBOutlet weak var DesLbl: UILabel!
    @IBOutlet weak var promotionLbl: UILabel!

    @IBOutlet weak var backBtn: UIButton!
    
    var selectedIndex = Int()
    let dateformatter = DateFormatter()
    var viewModel = BlogViewModel()

    override func viewDidLoad() {
        super.viewDidLoad()
        self.config()
        // Do any additional setup after loading the view.
    }
    
    func config(){
        self.TitleLbl.text = self.viewModel.BlogresultModel?.result.blog_details[selectedIndex].title
        self.DesLbl.attributedText = NSAttributedString(string: (self.viewModel.BlogresultModel?.result.blog_details[selectedIndex].content ?? "").html2String)

        self.ImgView.sd_setImage(with: URL(string: self.viewModel.BlogresultModel?.result.blog_details[selectedIndex].image ?? ""), placeholderImage: #imageLiteral(resourceName: "applogo") , completed: nil)
        
        if let timestamp = self.viewModel.BlogresultModel?.result.blog_details[selectedIndex].date {
            let date = Date(timeIntervalSince1970: TimeInterval(timestamp) ?? 0)
            // Use 'date' here
            dateformatter.dateFormat = "yyyy-MM-dd"
            self.DateLbl.text = dateformatter.string(from: date)
        }
        self.YoutubeView.delegate = self
        self.YoutubeView.isHidden = false
        self.YoutubeView.playVideo()
        self.getYoutubeId()
        self.ContentView.viewRadius(radius: 15)
        self.promotionLbl.viewRadius(radius: 5)
        if self.viewModel.BlogresultModel?.result.blog_details[selectedIndex].promotion == "true" {
            self.promotionLbl.isHidden = false
        }else{
            self.promotionLbl.isHidden = true
        }
        self.backBtn.isHidden = true
        self.navigationController?.customNavigationBarView(title: "\(self.viewModel.BlogresultModel?.result.blog_details[selectedIndex].title ?? "")", fColor: "whitecolor", fontName: UIFont(name: APP_FONT_REGULAR, size: 20), vc: self)
        self.navigationController?.customRightBarButtonView(title: "", fColor: "whitecolor", fontName: UIFont(name: APP_FONT_REGULAR, size: 18), imageName: "detail_back", isLeft: true, vc: self, transparantView: false)
        self.viewBlog()
    }
    
    func viewBlog() {
        self.viewModel.viewBlogData(Blog_id: "\(self.viewModel.BlogresultModel?.result.blog_details[selectedIndex].id ?? 0)", onSuccess: { (success) in
            print(success)
            
        }) { (failure) in

        }
    }
    
    func getYoutubeId() {
        if (self.viewModel.BlogresultModel?.result.blog_details[selectedIndex].youTube_link ?? "") != "" {
            do {
                let regex = try NSRegularExpression(pattern: "(?<=v(=|/))([-a-zA-Z0-9_]+)|(?<=youtu.be/)([-a-zA-Z0-9_]+)", options: NSRegularExpression.Options.caseInsensitive)
                let match = regex.firstMatch(in: (self.viewModel.BlogresultModel?.result.blog_details[selectedIndex].youTube_link ?? ""), options: NSRegularExpression.MatchingOptions.reportProgress, range: NSRange(location: 0, length: (self.viewModel.BlogresultModel?.result.blog_details[selectedIndex].youTube_link ?? "").lengthOfBytes(using: .utf8)))
                let range = match?.range(at: 0)
                let youTubeID = ((self.viewModel.BlogresultModel?.result.blog_details[selectedIndex].youTube_link ?? "") as NSString).substring(with: range!)
                print(youTubeID)
                if youTubeID != "" {
                    let playerVars = ["origin": "https://youtu.be", "playsinline": "0"]
                    self.YoutubeView.isHidden = false
                    self.YoutubeView.load(withVideoId: youTubeID, playerVars: playerVars)
                }
            } catch {
            }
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

    @IBAction func backBtn_Act(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    

}

extension ViewBlogVC: WKYTPlayerViewDelegate {
    func playerView(_ playerView: WKYTPlayerView, didChangeTo state: WKYTPlayerState) {
        if state == .playing {
            playerView.isHidden = false
        }
        else if state == .paused {
            playerView.isHidden = false
        }
    }
}
