//
//  PlanModel.swift
//  Joysale
//
//  Created by HTS-Air on 31/01/24.
//

import Foundation
import SwiftyJSON


class PlanDataModel {

    var result : PlanresultModel!
    var status : Bool!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        let resultJson = json["result"]
        if !resultJson.isEmpty{
            result = PlanresultModel(fromJson: resultJson)
        }
        status = json["status"].boolValue
    }

}

class PlanresultModel{

    var subscriptions : [PlanCategoryModel]!
    var currency_symbol : String!
    var currency_code : String!
    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        subscriptions = [PlanCategoryModel]()
        currency_code = json["currency_code"].stringValue
        currency_symbol = json["currency_symbol"].stringValue

        let categoryArray = json["plans"].arrayValue
        for categoryJson in categoryArray{
            let value = PlanCategoryModel(fromJson: categoryJson)
            subscriptions.append(value)
        }
    }
}

class PlanCategoryModel {

    var id : String!
    var name : String!
    var spl_name : String!
    var price : String!
    var subscription_price : String!
    var total_post : String!
    var total_duration : String!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        id = json["id"].stringValue
        name = json["name"].stringValue
        spl_name = json["spl_name"].stringValue
        price = json["price"].stringValue
        subscription_price = json["subscription_price"].stringValue
        total_post = json["total_post"].stringValue
        total_duration = json["total_duration"].stringValue

    }

}

class PlanModel {

    var message : String!
    var status : String!
    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        message = json["message"].string ?? json["result"].stringValue
        status = json["status"].stringValue
    }
}
