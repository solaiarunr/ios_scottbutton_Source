//
//  CharityViewModel.swift
//  Joysale
//
//  Created by HTS-Air on 09/02/24.
//

import Foundation

class CharityViewModel {
    
    var CharityresultModel: CharityDataModel?

    
    func getCharityData(onSuccess success: @escaping (Bool) -> Void, onFailure failure: @escaping (String) -> Void) {
        
        let parameter: [String: Any] = ["lang_type":DEFAULT_LANGUAGE_CODE]
    
        CallParsingFunction().postDataCall(subURl: CHARITY, params: parameter, onSuccess: { (response) in
            print(response)
            let rootClass = CharityDataModel.init(fromJson: response)
            self.CharityresultModel = rootClass
            success(self.CharityresultModel?.status ?? false)
        }) { (error) in
            failure(error?.localizedDescription ?? "")
        }
    }
}
