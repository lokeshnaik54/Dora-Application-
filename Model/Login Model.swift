//
//  Login Model.swift
//  DoraApplication
//
//  Created by Gopal Kumar on 13/03/26.
//

import Foundation

class LoginResponseData: Codable {
    static var currentUser: LoginResponseData?
    static let user_key = "DoraUserKey"
    
    var userId: String?
    var userName: String?
    var userType: String?
    var accessToken: String?
    var status: String?
    var error_description: String?

    static func save(_ data: LoginResponseData) {
        if let encoded = try? JSONEncoder().encode(data) {
            UserDefaults.standard.set(encoded, forKey: user_key)
            self.currentUser = data
        }
    }

    static func loadUser() -> Bool {
        if let data = UserDefaults.standard.data(forKey: user_key),
           let decodedUser = try? JSONDecoder().decode(LoginResponseData.self, from: data) {
            self.currentUser = decodedUser
            print("-----Loaded User------")
            return true
        }
        return false
    }
    
    static func logout() {
        UserDefaults.standard.removeObject(forKey: user_key)
        self.currentUser = nil
    }
}

    
//    init(data: [String: Any]) {
//        self.userId = data["UserID"] as? String
//        self.userName = data["userName"] as? String
//        self.userType = data["UserType"] as? String
//        self.status = data["status"] as? String
//        self.accessToken = data["access_token"] as? String
//    }
//
//    required init?(map:Map) {}
//
//    func mapping(map: ObjectMapper.Map) {
//        userId <- map["UserID"]
//        userName <- map["userName"]
//        userType <- map ["UserType"]
//        accessToken <- map["access_token"]
//        status <- map["status"]
//
//    }
