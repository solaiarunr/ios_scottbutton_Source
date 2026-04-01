//
//  CharityViewController.swift
//  Joysale
//
//  Created by HTS-Air on 08/02/24.
//

import UIKit

class CharityViewController: UIViewController {
    
    
    @IBOutlet weak var CharityTableView: UITableView!
    var viewModel = CharityViewModel()
    let dateformatter = DateFormatter()
    let delegate = UIApplication.shared.delegate as! AppDelegate

    override func viewDidLoad() {
        super.viewDidLoad()

        self.CharityTableView.delegate = self
        self.CharityTableView.dataSource = self
        self.CharityTableView.register(UINib(nibName: "CharityTableViewCell", bundle: nil), forCellReuseIdentifier: "CharityTableViewCell")

        // Do any additional setup after loading the view.
        self.configUI()
        // Do any additional setup after loading the view.
    }
    func getCharity() {
        self.viewModel.getCharityData(onSuccess: { (success) in
            print(success)
            self.CharityTableView.reloadData()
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

    
    func configUI() {
        self.navigationController?.customNavigationBarView(title: "Charity", fColor: "whitecolor", fontName: UIFont(name: APP_FONT_REGULAR, size: 20), vc: self)
        self.navigationController?.customRightBarButtonView(title: "", fColor: "whitecolor", fontName: UIFont(name: APP_FONT_REGULAR, size: 18), imageName: "detail_back", isLeft: true, vc: self, transparantView: false)
        self.getCharity()
    }


}

extension CharityViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.viewModel.CharityresultModel?.result.charity_details.count ?? 0
    }
   
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 60 // Set the height of each cell to 60 points
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "CharityTableViewCell") as! CharityTableViewCell
        cell.CharityTitleLbl.text = self.viewModel.CharityresultModel?.result.charity_details[indexPath.row].title
        cell.Charityimg.sd_setImage(with: URL(string: self.viewModel.CharityresultModel?.result.charity_details[indexPath.row].image ?? ""), placeholderImage: #imageLiteral(resourceName: "applogo") , completed: nil)
        
        if let timestamp = self.viewModel.CharityresultModel?.result.charity_details[indexPath.row].date {
            let date = Date(timeIntervalSince1970: TimeInterval(timestamp) ?? 0)
            // Use 'date' here
            dateformatter.dateFormat = "yyyy-MM-dd"
            cell.CharityTimeLbl.text = dateformatter.string(from: date)
        } else {
            // Handle the case where timestamp is nil
        }
        
        cell.CharityContentLbl.attributedText = NSAttributedString(string: (self.viewModel.CharityresultModel?.result.charity_details[indexPath.row].content ?? "").html2String)

        return cell
    }
   
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let pageObj = ViewCharityViewController()
        pageObj.selectedIndex = indexPath.row
        pageObj.viewModel = self.viewModel
        self.delegate.navigationController.pushViewController(pageObj, animated: true)
    }
   
}
