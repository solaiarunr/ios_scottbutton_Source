//
//  CharityModel.swift
//  Joysale
//
//  Created by HTS-Air on 09/02/24.
//

import Foundation
import SwiftyJSON


class CharityDataModel {

    var result : CharityresultModel!
    var status : Bool!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        let resultJson = json["result"]
        if !resultJson.isEmpty{
            result = CharityresultModel(fromJson: resultJson)
        }
        status = json["status"].boolValue
    }

}

class CharityresultModel{

    var charity_details : [CharityDetailModel]!
    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        charity_details = [CharityDetailModel]()
        let categoryArray = json["charity_details"].arrayValue
        for categoryJson in categoryArray{
            let value = CharityDetailModel(fromJson: categoryJson)
            charity_details.append(value)
        }
    }
}
class CharityDetailModel {

    var id : Int!
    var title : String!
    var posted_by : String!
    var date : String!
    var image : String!
    var content : String!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        id = json["id"].intValue
        title = json["title"].stringValue
        posted_by = json["posted_by"].stringValue
        date = json["date"].stringValue
        image = json["image"].stringValue
        content = json["content"].stringValue
    }

}
