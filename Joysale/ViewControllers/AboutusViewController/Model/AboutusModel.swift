//
//  AboutusModel.swift
//  Joysale
//
//  Created by HTS-Air on 10/02/24.
//

import Foundation
import SwiftyJSON

class AboutusModel {

    var result : AboutusresultModel!
    var status : Bool!

    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        let resultJson = json["result"]
        if !resultJson.isEmpty{
            result = AboutusresultModel(fromJson: resultJson)
        }
        status = json["status"].boolValue
    }

}


class AboutusresultModel{

    var youtube_url : String!
    var description : String!
    
    init(fromJson json: JSON!){
        if json.isEmpty{
            return
        }
        
        youtube_url = json["youtube_url"].stringValue
        description = json["description"].stringValue
    }
}
