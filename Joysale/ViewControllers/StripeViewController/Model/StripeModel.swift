//
//  StripeModel.swift
//  Joysale_Swift
//
//  Created by Hitasoft on 01/07/21.
//  Copyright © 2021 Hitasoft. All rights reserved.
//

import Foundation
import SwiftyJSON


class StripeDataModel{
    var status: String!
    var customer: String!
    var ephemeralKey: String!
    var paymentIntent: String!
    var client_token: String!
    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        status = json["status"].stringValue
        customer = json["customer"].stringValue
        ephemeralKey = json["ephemeralKey"].stringValue
        paymentIntent = json["paymentIntent"].stringValue
        client_token = json["client_token"].stringValue
    }
    
    init(status: String = "",customer: String = "", ephemeralKey: String = "", paymentIntent: String = "", client_token: String = "") {
        self.status = status
        self.customer = customer
        self.ephemeralKey = ephemeralKey
        self.paymentIntent = paymentIntent
        self.client_token = client_token
    }
}
