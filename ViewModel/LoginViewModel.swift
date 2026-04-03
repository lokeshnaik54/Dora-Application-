import Foundation
import Alamofire

@MainActor
class LoginViewModel: ObservableObject {
    
    @Published var currentUser: LoginResponseData?
    @Published var errorMessage: String?
    @Published var isLoading : Bool = false
    @Published var showAlert : Bool = false

    func login(email: String, password: String) async {
        
        isLoading = true
        
        let url = Constant.WebServicesApi.login

        let params: [String: Any] = [
            "username": email,
            "password": password,
            "grant_type": "password",
            "client_id": "eonepayPolicyAuthApp"
        ]
        
        let headers: HTTPHeaders = ["Content-type":"application/x-www-form-urlencoded"]
        do {
            
            let result: LoginResponseData =  try await ApiManager.shared.fetchApi(
                url: url,
                parameters: params,
                method: .post,
                header: headers
            )
            self.currentUser = result
            LoginResponseData.save(result)
            self.isLoading = false
            
        } catch {
            self.errorMessage = error.localizedDescription
            print("Login failed: \(error)")
            isLoading = false
        }
        
    }
}
