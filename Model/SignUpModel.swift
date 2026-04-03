//
//  SignUpModel.swift
//  TLCSnap Dummy
//
//  Created by Gopal Kumar on 03/02/26.
//

import Foundation
//import ObjectMapper

class SignUpModel : Codable {
    
    var Status: String?
    var StatusCode: String?
    var message: String?
    var Data: String?
    var MessageDetail: String?
    var Statuscode: String?
    var StatusMessage :   String?
    var Id: String?
    var UserName : String?
    var RoleId: String?
    var CreatedBy: String?
    var Message: String?
    var EmailId: String?
    var PhoneNumber: String?
    var ContactId: String?
    var ErrorMessage: String?
    var RenewalPaymentUpdatedStatus: Bool?
    var TwilioVerification: String?
    var Twiliio: String?
    
    init() {}
}
//    required init(map:Map) {
//
//    }

//    func mapping(map:Map) {
//        status <- map["Status"]
//        statusCode <- map["StatusCode"]
//        message <- map["message"]
//        dataMessage <- map["Data"]
//        messageDetail <- map["MessageDetail"]
//        statuscode <- map["Statuscode"]
//        statusMessage <- map["StatusMessage"]
//        id <- map["Id"]
//        userName <- map["UserName"]
//        roleId <- map["RoleId"]
//        createdBy <- map["CreatedBy"]
//        resMessage <- map["Message"]
//        emailId <- map["EmailId"]
//        phoneNumber <- map["PhoneNumber"]
//        contactId <- map["ContactId"]
//        errorMessage <- map["ErrorMessage"]
//        renewalPaymentUpdatedStatus <- map["Status"]
//        twilioVerification <- map["TwilioVerification"]
//        regTwilioVerification <- map["Twiliio"]
//    }
//}



