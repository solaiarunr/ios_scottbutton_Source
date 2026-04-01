//
//  BlogViewController.swift
//  Joysale
//
//  Created by HTS-Air on 08/02/24.
//

import UIKit

class BlogViewController: UIViewController {
    
    @IBOutlet weak var BlogTableView: UITableView!
    let dateformatter = DateFormatter()
    let delegate = UIApplication.shared.delegate as! AppDelegate

    var viewModel = BlogViewModel()


    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.BlogTableView.delegate = self
        self.BlogTableView.dataSource = self
        self.BlogTableView.register(UINib(nibName: "BlogTableViewCell", bundle: nil), forCellReuseIdentifier: "BlogTableViewCell")
        self.configUI()
    }
    
    func getBlog() {
        self.viewModel.getBlogData(onSuccess: { (success) in
            print(success)
            self.BlogTableView.reloadData()
        }) { (failure) in

        }
    }

    override func viewWillAppear(_ animated: Bool) {
        self.getBlog()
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
        self.navigationController?.customNavigationBarView(title: "Blog", fColor: "whitecolor", fontName: UIFont(name: APP_FONT_REGULAR, size: 20), vc: self)
        self.navigationController?.customRightBarButtonView(title: "", fColor: "whitecolor", fontName: UIFont(name: APP_FONT_REGULAR, size: 18), imageName: "detail_back", isLeft: true, vc: self, transparantView: false)
        
        let image = UIImage(named: "editBtn")
        
        // Create a UIButton with the custom image
        let button = UIButton(type: .custom)
        button.setImage(image, for: .normal)
        button.tintColor = UIColor(named: "whitecolor")
        button.addTarget(self, action: #selector(rightButtonTapped), for: .touchUpInside)
        
        // Create a UIBarButtonItem with the custom UIButton
        let rightButton = UIBarButtonItem(customView: button)
        
        // Set the button as the right bar button item
        navigationItem.rightBarButtonItem = rightButton
        
        self.getBlog()
        
    }
    @objc func rightButtonTapped() {
        // Handle button tap
        print("Right button tapped!")
        
        let pageObj = CreateBlogViewController()
        self.navigationController?.pushViewController(pageObj, animated: true)
    }
}

extension BlogViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.viewModel.BlogresultModel?.result.blog_details.count ?? 0
    }
   
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 220 // Set the height of each cell to 60 points
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "BlogTableViewCell") as! BlogTableViewCell
        cell.BlogTitleLbl.text = self.viewModel.BlogresultModel?.result.blog_details[indexPath.row].title
        cell.ViewCountLbl.text = "\(self.viewModel.BlogresultModel?.result.blog_details[indexPath.row].view_count ?? "") Views"
        cell.Blogimg.sd_setImage(with: URL(string: self.viewModel.BlogresultModel?.result.blog_details[indexPath.row].image ?? ""), placeholderImage: #imageLiteral(resourceName: "applogo") , completed: nil)
        
        if let timestamp = self.viewModel.BlogresultModel?.result.blog_details[indexPath.row].date {
            let date = Date(timeIntervalSince1970: TimeInterval(timestamp) ?? 0)
            // Use 'date' here
            dateformatter.dateFormat = "yyyy-MM-dd"
            cell.BlogTimeLbl.text = dateformatter.string(from: date)
        } else {
            // Handle the case where timestamp is nil
        }

        cell.BlogContentLbl.attributedText = NSAttributedString(string: (self.viewModel.BlogresultModel?.result.blog_details[indexPath.row].content ?? "").html2String)

        return cell
    }
   
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        let pageObj = ViewBlogVC()
        pageObj.selectedIndex = indexPath.row
        pageObj.viewModel = self.viewModel
        self.delegate.navigationController.pushViewController(pageObj, animated: true)

    }
   
}
