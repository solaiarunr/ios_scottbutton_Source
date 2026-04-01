//
//  AboutusViewModel.swift
//  Joysale
//
//  Created by HTS-Air on 10/02/24.
//

import Foundation

class AboutusViewModel {
    
    var subresult: AboutusModel?
    
    
    public func Aboutus(onSuccess success: @escaping (Bool) -> Void, onFailure failure: @escaping (String) -> Void) {
        
        let parameter: [String: Any] = ["lang_type":DEFAULT_LANGUAGE_CODE]
        CallParsingFunction().postDataCall(subURl: ABOUTUS, params: parameter, onSuccess: { (response) in
            print(response)
            let rootClass = AboutusModel.init(fromJson: response)
            self.subresult = rootClass
            success(self.subresult?.status ?? false)
        }) { (error) in
            failure(error?.localizedDescription ?? "")
        }
    }
}
