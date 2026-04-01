//
//  AboutusViewController.swift
//  Joysale
//
//  Created by HTS-Air on 10/02/24.
//

import UIKit
import YoutubePlayer_in_WKWebView

class AboutusViewController: UIViewController {
    
    @IBOutlet weak var YoutubeView: WKYTPlayerView!
    @IBOutlet weak var DesLbl: UILabel!
    
    
    var viewModel = AboutusViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.config()
        // Do any additional setup after loading the view.
    }
    func getAboutus() {
        self.viewModel.Aboutus(onSuccess: { (success) in
            print(success)
            self.DesLbl.attributedText = NSAttributedString(string: (self.viewModel.subresult?.result.description ?? "").html2String, attributes: [NSAttributedString.Key.font: UIFont(name: APP_FONT_REGULAR, size: 15) ?? UIFont.systemFont(ofSize: 14)])
            self.getYoutubeId()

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
        self.getAboutus()
        self.YoutubeView.delegate = self
        self.YoutubeView.isHidden = false
        self.YoutubeView.playVideo()
        self.getYoutubeId()
        self.navigationController?.customNavigationBarView(title: "aboutus", fColor: "whitecolor", fontName: UIFont(name: APP_FONT_REGULAR, size: 20), vc: self)
        self.navigationController?.customRightBarButtonView(title: "", fColor: "whitecolor", fontName: UIFont(name: APP_FONT_REGULAR, size: 18), imageName: "detail_back", isLeft: true, vc: self, transparantView: false)
        
    }
    
    func getYoutubeId() {
        if (self.viewModel.subresult?.result.youtube_url ?? "") != "" {
            do {
                let regex = try NSRegularExpression(pattern: "(?<=v(=|/))([-a-zA-Z0-9_]+)|(?<=youtu.be/)([-a-zA-Z0-9_]+)", options: NSRegularExpression.Options.caseInsensitive)
                let match = regex.firstMatch(in: (self.viewModel.subresult?.result.youtube_url ?? ""), options: NSRegularExpression.MatchingOptions.reportProgress, range: NSRange(location: 0, length: (self.viewModel.subresult?.result.youtube_url ?? "").lengthOfBytes(using: .utf8)))
                let range = match?.range(at: 0)
                let youTubeID = ((self.viewModel.subresult?.result.youtube_url ?? "") as NSString).substring(with: range!)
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
    
    
}

extension AboutusViewController: WKYTPlayerViewDelegate {
    func playerView(_ playerView: WKYTPlayerView, didChangeTo state: WKYTPlayerState) {
        if state == .playing {
            playerView.isHidden = false
        }
        else if state == .paused {
            playerView.isHidden = false
        }
    }
}
