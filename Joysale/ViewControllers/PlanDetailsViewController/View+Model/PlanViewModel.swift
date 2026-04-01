//
//  PlanViewModel.swift
//  Joysale
//
//  Created by HTS-Air on 31/01/24.
//

import Foundation

class PlanViewModel {
    
    var PlanresultModel: PlanDataModel?
    var Planresult: PlanModel?

    public func PlanSubscription(subscription_id: String, payment_type: String, user_id: String, pay_nonce: String,currency_code: String,amount: String, onSuccess success: @escaping (String) -> Void, onFailure failure: @escaping (String) -> Void) {
        
        let parameter: [String: Any] = ["lang_type":DEFAULT_LANGUAGE_CODE, "subscription_id": subscription_id, "payment_type": payment_type, "user_id": user_id, "pay_nonce": pay_nonce, "currency_code": currency_code, "amount": amount]
        CallParsingFunction().postDataCall(subURl: Subcription_PAYMENT, params: parameter, onSuccess: { (response) in
            print(response)
            let rootClass = PlanModel.init(fromJson: response)
            self.Planresult = rootClass
            success(self.Planresult?.status ?? "false")
        }) { (error) in
            failure(error?.localizedDescription ?? "")
        }
    }
    
    func getPlanData(onSuccess success: @escaping (Bool) -> Void, onFailure failure: @escaping (String) -> Void) {
        
        let parameter: [String: Any] = ["lang_type":DEFAULT_LANGUAGE_CODE]
    
        CallParsingFunction().postDataCall(subURl: get_plan, params: parameter, onSuccess: { (response) in
            print(response)
            let rootClass = PlanDataModel.init(fromJson: response)
            self.PlanresultModel = rootClass
            success(self.PlanresultModel?.status ?? false)
        }) { (error) in
            failure(error?.localizedDescription ?? "")
        }
    }
}
