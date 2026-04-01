//
//  markassoldListViewController.swift
//  Joysale
//
//  Created by HTS-Air on 16/02/24.
//

import UIKit

class markassoldListViewController: UIViewController {
    
    @IBOutlet weak var ListTableView: UITableView!

    var viewModel = SoldListViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.config()
        // Do any additional setup after loading the view.
    }
    func getSoldList() {
        self.viewModel.getSoldList(onSuccess: { (success) in
            print(success)

            
        }) { (failure) in

        }
    }

    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.isNavigationBarHidden = true

    }


 

    func config(){
        self.getSoldList()
        
    }
    

}
