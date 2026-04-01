//
//  ReportModel.swift
//  Joysale
//
//  Created by HTS-Air on 30/01/24.
//

import Foundation
import SwiftyJSON


class ContactusModel{

    var message : String!
    var status : Bool!
    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        message = json["message"].string ?? json["result"].stringValue
        status = json["status"].boolValue
    }
}
