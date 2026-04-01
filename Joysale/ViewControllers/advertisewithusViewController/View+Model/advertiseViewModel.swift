//
//  advertiseViewModel.swift
//  Joysale
//
//  Created by HTS-Air on 16/02/24.
//

import Foundation

class AdvertiseViewModel {
    
    var subresult: AdvertiseModel?
    
    
    public func avertiseWithus(onSuccess success: @escaping (Bool) -> Void, onFailure failure: @escaping (String) -> Void) {
        
        let parameter: [String: Any] = ["lang_type":DEFAULT_LANGUAGE_CODE]
        CallParsingFunction().postDataCall(subURl: ADVERTISE_WITH_US, params: parameter, onSuccess: { (response) in
            print(response)
            let rootClass = AdvertiseModel.init(fromJson: response)
            self.subresult = rootClass
            success(self.subresult?.status ?? false)
        }) { (error) in
            failure(error?.localizedDescription ?? "")
        }
    }
}
