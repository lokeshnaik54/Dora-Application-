


import SwiftUI


struct SignUpView: View {
    
    @StateObject var signUpviewModel = SignUpViewModel()
    @State var userName:String = ""
    @State var password : String = ""
    @State var email : String = ""
    @State var conformPassword = ""
    @State var phoneNumber : String = ""
    @State var checkBox : Bool = false
    //    @State var navigateTonext : Bool = false
    @State var showAlert : Bool = false
    @State var errorMessage : String = ""
    
    @State var userNameError : String = ""
    @State var emailError : String = ""
    @State var phoneNumberError : String = ""
    @State var passwordError : String = ""
    @State var conformPasswordError:String = ""
    @State var checkBoxError:String = ""
    
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        ZStack{
            Color("bg_color")
                .ignoresSafeArea()
            VStack{
                CustomNavigation(title: "SignUp",leftImage: "chevron.left")
                    .padding([.top,.bottom],20)
                ScrollView {
                    VStack{
                        Text("Create an Account?")
                            .font(.system(size: 24, weight: .bold))
                            .font(.headline)
                            .padding([.top,.bottom],20)
                        textFields
                            .padding(.horizontal)
                        // SignUp Button
                        CustomButton(title: "SignUp", accentColor: Color.blue, action: {
                            handleSignupLogic()
                        }, forgroundColor: .white)
                        .padding([.bottom,.horizontal,.top], 20)
                        .navigationBarBackButtonHidden(true)
                    }
                    .background(Color.white)
                    .cornerRadius(35)
                    .shadow(color: Color.black.opacity(0.05), radius: 10, y: 0)
                    .padding(.top,30)
                    .padding(.horizontal,20)
                }
            }
            if showAlert{
                Color.black.opacity(0.2)
                    .ignoresSafeArea()
                ShowAlert(alertMessage: errorMessage, title: "Alert",butttonTitle1: "Ok", isPresented: $showAlert)
                    .onTapGesture {
                        showAlert = false
                    }
            }
            if signUpviewModel.isLoading{
                ProgressBar()
            }
        }
        .disabled(signUpviewModel.isLoading)
        
    }
    
    
    private var textFields : some View {
        VStack{
            // UserName TextField
            CustomTextField(title:"UserName",placeholder: "User Name", text:$userName)
                .padding(.bottom,6)
                .onChange(of: userName) { newValue in
                    if newValue.contains(" ") {
                        userName = newValue.replacingOccurrences(of: " ", with: "")
                    }
                    userNameError = ""
                }
            errorText(userNameError)
            // Email TextField
            CustomTextField(title:"Email",placeholder: "Email",text: $email)
                .padding(.bottom,6)
                .onChange(of: email) { _ in
                    emailError = ""
                }
            errorText(emailError)
            
            // PhoneNumber TextField
            
            VStack(spacing: 5) {
                CustomTextField(title:"Phone Number",placeholder: "Phone Number", text: $phoneNumber)
                    .padding(.bottom,6)
                    .onChange(of: phoneNumber) { newValue in
                        if newValue.count > 10 {
                            phoneNumber = String(newValue.prefix(10))
                        }
                        phoneNumberError = ""
                    }
                errorText(phoneNumberError)
            }
            
            // Password TextField
            CustomTextField(title: "Password",placeholder: "Password", text: $password)
                .padding(.bottom,6)
                .onChange(of: password) { newValue in
                    passwordError = ""
                }
            errorText(passwordError)
            CustomTextField(title: "Confirm Password",placeholder: "Confirm Password", text: $conformPassword)
                .padding(.bottom,6)
                .onChange(of: conformPassword) { newValue in
                    conformPasswordError = ""
                }
            errorText(conformPasswordError)
            VStack{
                HStack {
                    Image(checkBox ? "CheckedBoxMarked" : "UnCheckedBox")
                        .resizable()
                        .frame(width: 40,height: 40)
                        .onTapGesture {
                            checkBox.toggle()
                            checkBoxError = ""
                        }
                    Text("I Agree The Terms & Conditions.")
                        .font(.subheadline)
                    Spacer()
                }
                errorText(checkBoxError)
                    .padding(.vertical,-10)
            }
        }
        
    }
    
    func handleSignupLogic() {
        if validate() {
            Task {
                await signUpviewModel.signUp(
                    userName: userName,
                    email: email,
                    password: password,
                    phoneNumber: phoneNumber,
                    checkBox: checkBox
                )
                if signUpviewModel.signUp.Status?.lowercased() == "success" {
                    appState.login()
                } else {
                    errorMessage = signUpviewModel.signUp.message ??
                                   signUpviewModel.signUp.ErrorMessage ??
                                   signUpviewModel.signUp.Message ??
                                   "SignUp Failed"
                    
                    showAlert = true
                }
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
                .padding(.bottom,6)
        }
    }
    
    
    func validate() -> Bool {
        
        userNameError = ""
        emailError  = ""
        phoneNumberError  = ""
        passwordError = ""
        conformPasswordError = ""
        
        var isValid = true
        
        if userName.trimmingCharacters(in: .whitespaces).isEmpty {
            userNameError = "Please Enter username"
            isValid = false
        }
        if !email.contains("@") || email.count < 5 {
            emailError = "Please Enter a valid email"
            isValid = false
        }
        if email.trimmingCharacters(in: .whitespaces).isEmpty{
            emailError = "Please Enter Email"
            isValid = false
        }
        if phoneNumber.count != 10 {
            phoneNumberError = "Phone number must be 10 digits"
            isValid = false
        }
        if phoneNumber.isEmpty{
            phoneNumberError = "Please Enter Phone Number"
            isValid = false
        }
        if password.count < 8 {
            passwordError = "Password must be at least 8 characters"
            isValid = false
        }
        if password.isEmpty{
            passwordError = "Please Enter Password"
            isValid = false
        }
        if password != conformPassword {
            conformPasswordError = "Passwords does not matched"
            isValid = false
        }
        if conformPassword.isEmpty{
            conformPasswordError = "Please Enter ConfirmPassword"
            isValid = false
        }
        if !checkBox {
            checkBoxError = "Please agree to the Terms & Conditions"
            isValid = false
        }
        return isValid
    }
    
}



struct SignUpView_Previews: PreviewProvider {
    static var previews: some View {
        SignUpView()
    }
}
