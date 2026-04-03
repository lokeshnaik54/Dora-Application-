//
//  AppState.swift
//  DoraApplication
//
//  Created by Gopal Kumar on 02/04/26.
//

import Foundation

class AppState: ObservableObject {
    @Published var isLoggedIn: Bool = LoginResponseData.loadUser()
    
    func logout() {
        isLoggedIn = false
    }
    
    func login() {
        isLoggedIn = true
    }
}
