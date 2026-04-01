//
//  markassoldListModel.swift
//  Joysale
//
//  Created by HTS-Air on 16/02/24.
//

import Foundation
import SwiftyJSON

class SoldListModel {

    var result : SoldListresultModel!
    var status : Bool!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        let resultJson = json["result"]
        if !resultJson.isEmpty{
            result = SoldListresultModel(fromJson: resultJson)
        }
        status = json["status"].boolValue
    }

}
class SoldListresultModel{

    var user_id : String!
    var user_name : String!
    var user_img : String!
    
    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        
        user_id = json["user_id"].stringValue
        user_name = json["user_name"].stringValue
        user_img = json["user_img"].stringValue
    }
}
class SoldResponseModel {

    var message : String!
    var status : Bool!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
      
        message = json["message"].stringValue
        status = json["status"].boolValue
    }

}
