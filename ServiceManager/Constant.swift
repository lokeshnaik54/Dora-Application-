//
//  Constant.swift
//  DoraApplication
//
//  Created by Gopal Kumar on 13/03/26.
//

import Foundation

class Constant {
    private enum BaseUrl : String {
        case demo = "https://www.eonebroker.com/EONEBROKER_DEMO_API"
    }
    struct WebServicesApi {
        static let baseUrl = BaseUrl.demo.rawValue
        static let login = WebServicesApi.baseUrl+"/EPIS/token"
        static let signUp = WebServicesApi.baseUrl+"/EPIS/Security/MobileRegister"
    }
}
