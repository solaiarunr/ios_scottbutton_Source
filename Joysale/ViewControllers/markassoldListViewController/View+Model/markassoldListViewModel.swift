//
//  markassoldListViewModel.swift
//  Joysale
//
//  Created by HTS-Air on 16/02/24.
//

import Foundation

class SoldListViewModel {
    
    var subresult: SoldListModel?
    var subresultsold: SoldResponseModel?
    
    
    public func getSoldList(onSuccess success: @escaping (Bool) -> Void, onFailure failure: @escaping (String) -> Void) {
        
        let parameter: [String: Any] = ["lang_type":DEFAULT_LANGUAGE_CODE]
        CallParsingFunction().postDataCall(subURl: REQUEST_LIST, params: parameter, onSuccess: { (response) in
            print(response)
            let rootClass = SoldListModel.init(fromJson: response)
            self.subresult = rootClass
            success(self.subresult?.status ?? false)
        }) { (error) in
            failure(error?.localizedDescription ?? "")
        }
    }
    
    public func markusSold(onSuccess success: @escaping (Bool) -> Void, onFailure failure: @escaping (String) -> Void) {
        
        let parameter: [String: Any] = ["lang_type":DEFAULT_LANGUAGE_CODE]
        CallParsingFunction().postDataCall(subURl: MARK_AS_SOLD, params: parameter, onSuccess: { (response) in
            print(response)
            let rootClass = SoldResponseModel.init(fromJson: response)
            self.subresultsold = rootClass
            success(self.subresultsold?.status ?? false)
        }) { (error) in
            failure(error?.localizedDescription ?? "")
        }
    }
}
