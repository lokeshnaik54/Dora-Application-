

import SwiftUI

struct CreateNewPolicyView: View {
    
    @State private var showDatePicker = false
    @State var email : String = ""
    @State var phoneNo : String = ""
    @State var policyEffectiveDate : String = ""
    @State var selectedDate: Date = Date.now
    @State private var isIndividual: Bool = true
    @State private var hasWorkerComp: Bool = false
    
    @State var policyEffectiveDateError : String = ""
    @State var insuredEmailError : String = ""
    @State var phoneNumberError : String = ""
    
    var body: some View {
        ZStack{
            Color("bg_color")
                .ignoresSafeArea()
            VStack{
                CustomNavigation(title: "Policy",leftImage: "chevron.left")
                    .padding([.top,.bottom],30)
                VStack{
                    content
                }
                .background(Color.white)
                .cornerRadius(15)
                .shadow(color: Color.black.opacity(0.10), radius: 10, y: 0)
                .padding([.top,.horizontal],20)
                Spacer()
            }
            .navigationBarBackButtonHidden(true)
        }
    }
    
    private var content: some View {
        VStack(spacing: 15) {
            VStack(spacing: 0) {
                policyEffectiveDateTextField
                errorText(policyEffectiveDateError)
                    .onChange(of: policyEffectiveDate) { newValue in
                        policyEffectiveDateError = ""
                    }
            }
            VStack(spacing: 15) {
                CustomTextField(title: "Insured Email", placeholder: "Email", text: $email)
                errorText(insuredEmailError)
                    .onChange(of: email) { newValue in
                        insuredEmailError = ""
                    }
                
                CustomTextField(title: "Insured PhoneNumber", placeholder: "PhoneNumber", text: $phoneNo)
                    .onChange(of: phoneNo) { newValue in
                        if newValue.count > 10 {
                            phoneNo = String(newValue.prefix(10))
                        }
                        phoneNumberError = ""
                    }
                errorText(phoneNumberError)
            }
            
            
            VStack(alignment: .leading, spacing: 15) {
                Text("Your car has been registered?")
                    .font(.subheadline)
                    .foregroundColor(.black)
                    .padding(.bottom,10)
                HStack(spacing: 60) {
                    CustomRadioButton(title: "Individual", isSelected: isIndividual) {
                        isIndividual = true
                    }
                    CustomRadioButton(title: "Corporation", isSelected: !isIndividual) {
                        isIndividual = false
                    }
                }
                .padding(.bottom,10)
                
                Text("Work Compensation?")
                    .font(.subheadline)
                    .foregroundColor(.black)
                    .padding(.bottom,10)
                HStack(spacing: 130) {
                    CustomRadioButton(title: "Yes", isSelected: hasWorkerComp) {
                        hasWorkerComp = true
                    }
                    CustomRadioButton(title: "No", isSelected: !hasWorkerComp) {
                        hasWorkerComp = false
                    }
                }
            }
            .padding(.top, 10)
            CustomButton(title: "Continue",accentColor: Color.blue,action:  {
                if validateFields() {
                    print("Valid Form")
                }
            }, forgroundColor:.white)
            .padding(.bottom, 40)
            .padding(.top,20)
            
        }
        .padding(.top, 50)
        .padding(.horizontal, 20)
    }
    
    private var policyEffectiveDateTextField : some View {
        ZStack {
            VStack {
                CustomTextField(title: "Policy Effective Date ", placeholder: "Effective Date", text: $policyEffectiveDate)
                    .onTapGesture {
                        selectedDate = Calendar.current.date(byAdding: .day, value: 15, to: Date()) ?? Date()
                        showDatePicker = true
                    }
                    .popover(isPresented: $showDatePicker) {
                        VStack {
                            let startDate = Date()
                            let endDate = Calendar.current.date(byAdding: .day, value: 15, to: startDate) ?? startDate
                            DatePicker(
                                "",
                                selection: $selectedDate,
                                in: Date()...endDate,
                                displayedComponents: .date
                            )
                            .datePickerStyle(.graphical)
                            HStack {
                                Button("Cancel", role: .cancel) {
                                    showDatePicker = false
                                }
                                .padding(.leading, 20)
                                
                                Spacer()
                                
                                Button("Done") {
                                    policyEffectiveDate = selectedDate.formatted(date: .abbreviated, time: .omitted)
                                    showDatePicker = false
                                }
                                .padding(.trailing, 20)
                            }
                            .padding(.bottom, 10)
                        }
                        .presentationDetents([.medium])
                    }
            }
            
            Image(systemName: "calendar.badge.plus")
                .foregroundColor(Color.gray)
                .padding(.top, 25)
                .padding(.leading, 230)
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
        policyEffectiveDateError = ""
        insuredEmailError = ""
        phoneNumberError = ""
        
        var isValid = true
        if policyEffectiveDate.isEmpty {
            policyEffectiveDateError = "Please Enter Effective Date "
            isValid = false
        }
        
        if email.isEmpty {
            insuredEmailError = "Please Enter Email"
            isValid = false
        }
        if phoneNo.count != 10 {
            phoneNumberError = "Phone number must be 10 digits"
            isValid = false
        }
        if phoneNo.isEmpty{
            phoneNumberError = "Please Enter Phone Number"
            isValid = false
        }
        
        
        return isValid
    }
    
}

struct CreateNewPolicyView_Previews: PreviewProvider {
    static var previews: some View {
        CreateNewPolicyView()
    }
}
