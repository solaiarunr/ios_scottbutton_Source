//
//  ProfileModel.swift
//  Joysale_Swift
//
//  Created by Hitasoft on 11/06/20.
//  Copyright © 2020 Hitasoft. All rights reserved.
//

import Foundation
import SwiftyJSON
import UIKit


class ProfileModel {

    var result : ProfileResultModel!
    var status : Bool!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        let resultJson = json["result"]
        if !resultJson.isEmpty{
            result = ProfileResultModel(fromJson: resultJson)
        }
        status = json["status"].boolValue
    }

}
class SubscribeModel{
    
    var result : SubscribeResultModel!
    var status : String!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        let resultJson = json["result"]
        if !resultJson.isEmpty{
            result = SubscribeResultModel(fromJson: resultJson)
        }
        status = json["status"].stringValue
    }

}
class FreePostModel{
    
    var result : [ProductDetailModel]!
    var status : Bool!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        result = [ProductDetailModel]()
        let resultArray = json["result"].arrayValue
        for resultJson in resultArray{
            let value = ProductDetailModel(fromJson: resultJson)
            result.append(value)
        }
        status = json["status"].boolValue
    }

}


class SubscribeResultModel{
    
    var name : String!
    var plan_type : String!
    var plan_expiry_date : String!
    var price : String!
    var price_paid : String!
    var remaining_post : String!
    var subscription_price : String!
    var total_post : String!
    var autorenewal_status : String!
    var non_recurring_plan : String!
    
    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        name = json["name"].stringValue
        plan_type = json["plan_type"].stringValue
        plan_expiry_date = json["plan_expiry_date"].stringValue
        price = json["price"].stringValue
        price_paid = json["price_paid"].stringValue
        remaining_post = json["remaining_post"].stringValue
        subscription_price = json["subscription_price"].stringValue
        total_post = json["total_post"].stringValue
        autorenewal_status = json["autorenewal_status"].stringValue
        non_recurring_plan = json["non_recurring_plan"].stringValue
    }
}

class ProductDetailModel{

var balancePost : String!
var freepost : String!
var subscriptionEnable : Int!
var totalPost : String!
 
init(fromJson json: JSON!){
    if json.isEmpty{
        return
    }
    balancePost = json["balance_post"].stringValue
    freepost = json["freepost"].stringValue
    subscriptionEnable = json["subscription_enable"].intValue
    totalPost = json["total_post"].stringValue
}
 }


class ProfileResultModel{

    var city : String!
    var country : String!
    var email : String!
    var facebookId : String!
    var fullName : String!
    var location : String!
    var mobileNo : String!
    var rating : String!
    var ratingUserCount : String!
    var showMobileNo : Bool!
    var state : String!
    var stripeDetails : StripeDetailModel!
    var userId : Int!
    var userImg : String!
    var userName : String!
    var verification : VerificationModel!
    var emailVerification : String!
    var userImage: UIImage?
    var plan_activate_status : String!
    var remaining_post : String!
    var duration : String!
    var plan_type : String!
    var subscription_id : String!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        city = json["city"].stringValue
        emailVerification = json["email_verification"].stringValue
        country = json["country"].stringValue
        email = json["email"].stringValue
        facebookId = json["facebook_id"].stringValue
        fullName = json["full_name"].stringValue
        location = json["location"].stringValue
        mobileNo = json["mobile_no"].stringValue.replacingOccurrences(of: "+", with: "")
        rating = json["rating"].stringValue
        ratingUserCount = json["rating_user_count"].stringValue
        showMobileNo = json["show_mobile_no"].boolValue
        state = json["state"].stringValue
        let stripeDetailsJson = json["stripe_details"]
        if !stripeDetailsJson.isEmpty{
            stripeDetails = StripeDetailModel(fromJson: stripeDetailsJson)
        }
        userId = json["user_id"].intValue
        userImg = json["user_img"].stringValue
        userName = json["user_name"].stringValue
        plan_activate_status = json["plan_activate_status"].stringValue
        remaining_post = json["remaining_post"].stringValue
        duration = json["duration"].stringValue
        plan_type = json["plan_type"].stringValue
        subscription_id = json["subscription_id"].stringValue
        let verificationJson = json["verification"]
        if !verificationJson.isEmpty{
            verification = VerificationModel(fromJson: verificationJson)
        }
    }

}
class VerificationModel{

    var email : Bool!
    var facebook : Bool!
    var mobNo : Bool!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        email = json["email"].boolValue
        facebook = json["facebook"].boolValue
        mobNo = json["mob_no"].boolValue
    }

}
class StripeDetailModel{

    var stripePrivatekey : String!
    var stripePublickey : String!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        stripePrivatekey = json["stripe_privatekey"].stringValue
        stripePublickey = json["stripe_publickey"].stringValue
    }

}
class PromoCodeModel {

    var message : String!
    var status : String!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        message = json["message"].stringValue
        status = json["status"].stringValue
    }
}
class FollowerModel {

    var result : [String]!
    var status : Bool!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        result = [String]()
        let resultArray = json["result"].arrayValue
        for resultJson in resultArray{
            result.append(resultJson.stringValue)
        }
        status = json["status"].boolValue
    }
}
class StripeModel {

    var result : StripeResultModel!
    var status : Bool!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        let resultJson = json["result"]
        if !resultJson.isEmpty{
            result = StripeResultModel(fromJson: resultJson)
        }
        status = json["status"].boolValue
    }
}
class StripeResultModel {
     var stripePrivatekey : String!
    var stripePublickey : String!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        stripePrivatekey = json["stripe_privatekey"].stringValue
        stripePublickey = json["stripe_publickey"].stringValue
    }
}
