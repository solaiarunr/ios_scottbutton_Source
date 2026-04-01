//
//  ReportViewModel.swift
//  Joysale
//
//  Created by HTS-Air on 30/01/24.
//

import Foundation

class ContactusViewModel {
    
    var contactusModel: ContactusModel?
    
    public func getContactusData(title: String, email: String, user_id: String, description: String, phone_number: String, onSuccess success: @escaping (Bool) -> Void, onFailure failure: @escaping (String) -> Void) {
        
        let parameter: [String: Any] = ["lang_type":DEFAULT_LANGUAGE_CODE, "name": title, "email": email, "user_id": user_id, "phone_number": phone_number, "description": description]

        CallParsingFunction().postDataCall(subURl: CONTACT_US, params: parameter, onSuccess: { (response) in
            print(response)
            let rootClass = ContactusModel.init(fromJson: response)
            self.contactusModel = rootClass
            success(self.contactusModel?.status ?? false)
        }) { (error) in
            failure(error?.localizedDescription ?? "")
        }
    }
    
}
