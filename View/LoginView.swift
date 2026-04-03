import SwiftUI

struct LoginView: View {
    @StateObject var currentUser = LoginViewModel()
    @State var name : String = ""
    @State var password : String = ""
//    @State var navigateToDashBoard : Bool = false
    @State var navigateToSignUp : Bool = false
    @State var showAlert : Bool = false
    @State var errorMessage : String = ""
    @State var nameError: String = ""
    @State var passwordError: String = ""
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        ZStack {
            Color("bg_color")
                .ignoresSafeArea()
            
            ScrollView{
                VStack{
                    Text("Dora Brokerage")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(.blue)
                        .padding(.top,50)
                    VStack{
                        Text("Login")
                            .font(.system(size: 24, weight: .bold))
                            .padding(.top, 35)
                        
                        inputFields
                            .padding([.bottom,.top], 10)
                        
                        VStack(spacing: 5) {
                            CustomTextField(title: "Name", placeholder: "Username",  height: 50, text: $name).padding(.bottom,6)
                                .onChange(of: name) { newValue in
                                    nameError = ""
                                    if newValue.contains(" ") {
                                        name = newValue.replacingOccurrences(of: " ", with: "")
                                    }
                                }
                            errorText(nameError)
                            
                            CustomTextField(title: "Password", placeholder: "Password", height: 50,text:$password).padding(.bottom,6)
                                .onChange(of: password) { newValue in
                                    passwordError = ""
                                }
                            errorText(passwordError)
                        }
                        .padding(.horizontal)
                        
                        button
                            .padding(.vertical, 10)
                        
                        CustomButton(title: "Sign In", accentColor: .blue,action: {
                            handleLogin()
                        }, forgroundColor: .white)
                        .shadow(color: Color.black.opacity(0.15), radius: 10, y: 5)
                        .padding([.bottom,.horizontal], 20)
                        
                        Text("Or Sign in with")
                            .font(.caption)
                            .foregroundColor(.gray)
                            .padding(.bottom, 10)
                        HStack {
                            Text("New User?")
                                .foregroundColor(.gray)
                            Button("SIGN UP") {
                                navigateToSignUp = true
                            }
                            .bold()
                            .foregroundColor(.blue)
                        }
                        .font(.subheadline)
                        .padding(.bottom, 30)
                    }
                    .background(Color.white)
                    .cornerRadius(35)
                    .shadow(color: Color.black.opacity(0.05), radius: 10, y: 0)
                    .padding(.top,50)
                    .padding(.horizontal,20)
                }
                
            }
            if showAlert {
                Color.black.opacity(0.3).ignoresSafeArea()
                ShowAlert(alertMessage: errorMessage, title: "Alert", butttonTitle1: "Ok", isPresented: $showAlert)
                    .onTapGesture { showAlert = false }
            }
            
            if currentUser.isLoading {
                ProgressBar()
            }
            
        }
        .navigationDestination(isPresented: $navigateToSignUp) {
            SignUpView()
        }
        .disabled(currentUser.isLoading)
    }
    
    func handleLogin() {
        if !validateFields() {
            return
        }
        Task {
            await currentUser.login(email: name, password: password)
            if currentUser.currentUser?.status == "success" {

                appState.login()
            } else {
                errorMessage = currentUser.currentUser?.error_description ?? "Login failed. Please try again."
                showAlert = true
            }
        }
    }
    @ViewBuilder
    func errorText(_ message: String) -> some View {
        if !message.isEmpty {
            Text(message)
                .foregroundColor(Color("error_Color"))
                .font(.subheadline)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.leading,10)
                .padding(.top,2)
        }
    }
    
    func validateFields() -> Bool {
        nameError = ""
        passwordError = ""
        
        var isValid = true
        if name.trimmingCharacters(in: .whitespaces).isEmpty {
            nameError = "Please enter name"
            isValid = false
        }
        
        if password.trimmingCharacters(in: .whitespaces).isEmpty {
            passwordError = "Please enter password"
            isValid = false
        }
        
        return isValid
    }
    
    private var button: some View {
        HStack {
            CustomButton(title: "ForgotPassword?", accentColor: .clear, hight: 30, font:.subheadline, forgroundColor: .blue)
            Spacer()
            CustomButton(title: "ForgotUserName?", accentColor: .clear,  hight: 30, font:.subheadline,forgroundColor: .blue)
            
        }
        .padding(.horizontal,15)
        
    }
    
    private var inputFields: some View {
        VStack(alignment: .center, spacing: 4) {
            Text("Dora Brokerage Inc.")
                .bold()
                .font(.headline)
            Text("76-20 31st Avnue, NY 11370")
                .font(.caption)
                .foregroundColor(.gray)
        }
    }
}
