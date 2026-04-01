//
//  BlogViewModel.swift
//  Joysale
//
//  Created by HTS-Air on 09/02/24.
//

import Foundation

class BlogViewModel {
    
    var BlogresultModel: BlogDataModel?
    var Blogresult: BlogModel?

    public func CreateBlog(name: String, Email: String, user_id: String, phone_number: String,blog_content: String,youtube_url: String,uploaded_url: String, onSuccess success: @escaping (Bool) -> Void, onFailure failure: @escaping (String) -> Void) {
        
        let parameter: [String: Any] = ["lang_type":DEFAULT_LANGUAGE_CODE, "name": name, "Email": Email, "user_id": user_id, "phone_number": phone_number, "blog_content": blog_content, "youtube_url": youtube_url ,"uploaded_url": uploaded_url]
        CallParsingFunction().postDataCall(subURl: CREATE_BLOG, params: parameter, onSuccess: { (response) in
            print(response)
            let rootClass = BlogModel.init(fromJson: response)
            self.Blogresult = rootClass
            success(self.Blogresult?.status ?? false)
        }) { (error) in
            failure(error?.localizedDescription ?? "")
        }
    }
    
    func getBlogData(onSuccess success: @escaping (Bool) -> Void, onFailure failure: @escaping (String) -> Void) {
        
        let parameter: [String: Any] = ["lang_type":DEFAULT_LANGUAGE_CODE]
    
        CallParsingFunction().postDataCall(subURl: BLOG, params: parameter, onSuccess: { (response) in
            print(response)
            let rootClass = BlogDataModel.init(fromJson: response)
            self.BlogresultModel = rootClass
            success(self.BlogresultModel?.status ?? false)
        }) { (error) in
            failure(error?.localizedDescription ?? "")
        }
    }
    
    func viewBlogData(Blog_id: String,onSuccess success: @escaping (Bool) -> Void, onFailure failure: @escaping (String) -> Void) {
        
        let parameter: [String: Any] = ["lang_type":DEFAULT_LANGUAGE_CODE,"blog_id":Blog_id]
    
        CallParsingFunction().postDataCall(subURl: VIEW_BLOG, params: parameter, onSuccess: { (response) in
            print(response)
            let rootClass = BlogModel.init(fromJson: response)
            self.Blogresult = rootClass
            success(self.Blogresult?.status ?? false)
        }) { (error) in
            failure(error?.localizedDescription ?? "")
        }
    }
}
