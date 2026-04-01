//
//  BlogModel.swift
//  Joysale
//
//  Created by HTS-Air on 09/02/24.
//

import Foundation
import SwiftyJSON


class BlogDataModel {

    var result : BlogresultModel!
    var status : Bool!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        let resultJson = json["result"]
        if !resultJson.isEmpty{
            result = BlogresultModel(fromJson: resultJson)
        }
        status = json["status"].boolValue
    }

}

class BlogresultModel{

    var blog_details : [BlogDetailModel]!
    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        blog_details = [BlogDetailModel]()
        let categoryArray = json["blog_details"].arrayValue
        for categoryJson in categoryArray{
            let value = BlogDetailModel(fromJson: categoryJson)
            blog_details.append(value)
        }
    }
}
class BlogDetailModel {

    var id : Int!
    var title : String!
    var posted_by : String!
    var date : String!
    var promotion : String!
    var image : String!
    var content : String!
    var youTube_link : String!
    var view_count : String!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        id = json["id"].intValue
        title = json["title"].stringValue
        posted_by = json["posted_by"].stringValue
        date = json["date"].stringValue
        promotion = json["promotion"].stringValue
        image = json["image"].stringValue
        content = json["content"].stringValue
        youTube_link = json["youTube_link"].stringValue
        view_count = json["view_count"].stringValue
    }

}
class BlogModel {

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
