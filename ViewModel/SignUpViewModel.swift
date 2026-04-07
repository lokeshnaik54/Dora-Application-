import Foundation
import Alamofire


@MainActor

class SignUpViewModel: ObservableObject {
    @Published var signUp = SignUpModel()
    @Published var errorMessage: String?
    @Published var isLoading : Bool = false
    var currentUser: LoginResponseData?

    func signUp(userName: String, email: String, password: String, phoneNumber: String, checkBox: Bool) async {
 
        isLoading = true
        
        let url = Constant.WebServicesApi.signUp
        let dateResult = DateFormatter.localizedString(from: Date(), dateStyle: .short, timeStyle: .none)

        let roleId = "d1d1dab2-b23c-4da7-b8ba-5439239fcb68"
        let systemId = "eonepayPolicyAuthApp"

        let assignedRole: [[String: Any]] =
        [["RoleId": roleId, "RoleName": "Insured"]]
        let assignedSystem: [[String: Any]] = [[
            "Id": 1, "UserId": "", "SystemId": systemId, "Description": "",
            "IsActive": true, "CreatedBy": "", "CreatedDate": dateResult,
            "ModifiedBy": "", "ModifiedDate": dateResult
        ]]

        let jsonObj: [String: Any] = [
            "Id": "", "Email": email, "EmailConfirmed": true, "Password": password,
            "PhoneNumber": phoneNumber, "PhoneNumberConfirmed": false, "UserName": userName,
            "CreatedBy": userName, "ModifiedBy": userName, "UserType": "",
            "SecurityQuestionId": 1, "SecurityAnswer": "", "OTP": "",
            "AssignedRole": assignedRole, "AssignedSystem": assignedSystem
        ]

        do {
            let result: SignUpModel = try await ApiManager.shared.fetchApi1(
                url: url,
                parameters: jsonObj,
                method: .post
            )
            
            self.signUp = result
            await self.login(email: email, password: password)
            
        } catch {
            self.errorMessage = "Sign up failed: \(error.localizedDescription)"
            print("Error: \(error)")
            isLoading = false
        }
        isLoading = false
    }

    func login(email: String, password: String) async {
        isLoading = true
        let url = Constant.WebServicesApi.login
        let params: [String: Any] = [
            "username": email,
            "password": password,
            "grant_type": "password",
            "client_id": "eonepayPolicyAuthApp"
        ]
        
        let headers: HTTPHeaders = ["Content-type": "application/x-www-form-urlencoded"]

        do {
            let result: LoginResponseData = try await ApiManager.shared.fetchApi(
                url: url,
                parameters: params,
                method: .post,
                header: headers
            )
            self.currentUser = result
            LoginResponseData.save(result)
            self.isLoading = false
                
                print("Successfully logged in: \(result.userName ?? "No Name")")
            
        } catch {
            self.errorMessage = "Login failed: \(error.localizedDescription)"
            isLoading = false
        }
        isLoading = false
    }
}
