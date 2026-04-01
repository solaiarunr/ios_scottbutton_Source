//
//  ReportViewModel.swift
//  Joysale
//
//  Created by HTS-Air on 30/01/24.
//

import Foundation

class ReportViewModel {
    
    var reportModel: ReportModel?
    
    public func getReportData(title: String, email: String, user_id: String, description: String, onSuccess success: @escaping (Bool) -> Void, onFailure failure: @escaping (String) -> Void) {
        
        let parameter: [String: Any] = ["lang_type":DEFAULT_LANGUAGE_CODE, "report_title": title, "report_email": email, "user_id": user_id, "report_issue_description": description]

        CallParsingFunction().postDataCall(subURl: REPORT_URL, params: parameter, onSuccess: { (response) in
            print(response)
            let rootClass = ReportModel.init(fromJson: response)
            self.reportModel = rootClass
            success(self.reportModel?.status ?? false)
        }) { (error) in
            failure(error?.localizedDescription ?? "")
        }
    }
    
}
