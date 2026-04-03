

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
