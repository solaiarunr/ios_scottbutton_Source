//
//  SubscribeCategoryViewModel.swift
//  Joysale
//
//  Created by HTS-Air on 31/01/24.
//

import Foundation


class SubscribereViewModel {
    
    var subresultModel: SubscribeDataModel?
    var subresult: SubscribereModel?

    public func SubscribeCategory(category: [Int], user_id: String, onSuccess success: @escaping (Bool) -> Void, onFailure failure: @escaping (String) -> Void) {
//        convertToJSON(category)
        let parameter: [String: Any] = ["lang_type":DEFAULT_LANGUAGE_CODE, "category": "\(category)", "user_id": user_id]
        CallParsingFunction().postDataCall(subURl: SUBSCRIBE_CATEGORY, params: parameter, onSuccess: { (response) in
            print(response)
            let rootClass = SubscribereModel.init(fromJson: response)
            self.subresult = rootClass
            success(self.subresult?.status ?? false)
        }) { (error) in
            failure(error?.localizedDescription ?? "")
        }
    }
    func convertToJSON(_ images: [String]) -> (String) {
        let data = try! JSONSerialization.data(withJSONObject: images, options:.prettyPrinted)
        let jsonStr  = String(data: data, encoding: String.Encoding(rawValue: String.Encoding.utf8.rawValue))
        return (jsonStr ?? "")
    }
    public func UnsubscribeCategory(category: String, user_id: String, onSuccess success: @escaping (Bool) -> Void, onFailure failure: @escaping (String) -> Void) {
        
        let parameter: [String: Any] = ["lang_type":DEFAULT_LANGUAGE_CODE, "category": category, "user_id": user_id]
        CallParsingFunction().postDataCall(subURl: UNSUBSCRIBE_CATEGORY, params: parameter, onSuccess: { (response) in
            print(response)
            let rootClass = SubscribereModel.init(fromJson: response)
            self.subresult = rootClass
            success(self.subresult?.status ?? false)
        }) { (error) in
            failure(error?.localizedDescription ?? "")
        }
    }
    func getCategoryData(category_type: String, onSuccess success: @escaping (String) -> Void, onFailure failure: @escaping (String) -> Void) {
        
        let parameter: [String: Any] = ["lang_type":DEFAULT_LANGUAGE_CODE,"user_id": UserDefaultModule.shared.getUserData()?.user_id ?? "", "category_type": category_type]
    
        CallParsingFunction().postDataCall(subURl: GET_CATEGORY_URL, params: parameter, onSuccess: { (response) in
            print(response)
            let rootClass = SubscribeDataModel.init(fromJson: response)
            self.subresultModel = rootClass
            success(self.subresultModel?.status ?? "false")
        }) { (error) in
            failure(error?.localizedDescription ?? "")
        }
    }
}
