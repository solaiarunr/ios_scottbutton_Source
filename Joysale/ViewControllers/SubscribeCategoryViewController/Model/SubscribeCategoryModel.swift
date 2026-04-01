//
//  SubscribeCategoryModel.swift
//  Joysale
//
//  Created by HTS-Air on 31/01/24.
//

import Foundation
import SwiftyJSON


class SubscribeDataModel {

    var result : SubscriberesultModel!
    var status : String!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        let resultJson = json["result"]
        if !resultJson.isEmpty{
            result = SubscriberesultModel(fromJson: resultJson)
        }
        status = json["status"].stringValue
    }

}

class SubscriberesultModel{

    var category : [SubscribeCategoryModel]!
    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        category = [SubscribeCategoryModel]()
        let categoryArray = json["category"].arrayValue
        for categoryJson in categoryArray{
            let value = SubscribeCategoryModel(fromJson: categoryJson)
            category.append(value)
        }
        
    }
    
}
class SubscribeCategoryModel {

    var categoryId : Int!
    var categoryImg : String!
    var categoryName : String!
    var subcategory : [SubscribeSubcategoryModel]!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        categoryId = json["category_id"].intValue
        categoryImg = json["category_img"].stringValue
        categoryName = json["category_name"].stringValue
        subcategory = [SubscribeSubcategoryModel]()
        let subcategoryArray = json["subcategory"].arrayValue
        for subcategoryJson in subcategoryArray{
            let value = SubscribeSubcategoryModel(fromJson: subcategoryJson)
            subcategory.append(value)
        }
    }

}
class SubscribeSubcategoryModel{

    var subId : Int!
    var subName : String!
    var childCategory : [SubscribeChildCategoryModel]!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        subId = json["sub_id"].intValue
        subName = json["sub_name"].stringValue
        childCategory = [SubscribeChildCategoryModel]()
        let childCategoryArray = json["child_category"].arrayValue
        for childCategoryJson in childCategoryArray{
            let value = SubscribeChildCategoryModel(fromJson: childCategoryJson)
            childCategory.append(value)
        }
    }
}
class SubscribeChildCategoryModel{

    var childId : Int!
    var childName : String!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        childId = json["child_id"].intValue
        childName = json["child_name"].stringValue
    }
}
class SubscribereModel{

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
