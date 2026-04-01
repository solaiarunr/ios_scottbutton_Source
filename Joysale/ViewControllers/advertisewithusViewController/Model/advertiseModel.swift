//
//  advertiseModel.swift
//  Joysale
//
//  Created by HTS-Air on 16/02/24.
//

import Foundation
import SwiftyJSON

class AdvertiseModel {

    var result : AdvertiseresultModel!
    var status : Bool!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        let resultJson = json["result"]
        if !resultJson.isEmpty{
            result = AdvertiseresultModel(fromJson: resultJson)
        }
        status = json["status"].boolValue
    }

}
class AdvertiseresultModel{

    var document_url : String!
    var description : String!
    
    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        
        document_url = json["document_url"].stringValue
        description = json["description"].stringValue
    }
}
