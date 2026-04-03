//
//  ShowAlert.swift
//  DoraApplication
//
//  Created by Gopal Kumar on 17/03/26.
//

//import SwiftUI

//struct ShowAlert: View {
//    var alertMessage : String? = ""
//    var title : String? = ""
//    var butttonTitle1:String? = ""
//    var buttonTitle : String? = ""
//    var onCancel : (() -> Void)?
//    @Binding var isPresented: Bool
//
//    var body: some View {
//        VStack {
//            Text(title ?? "")
//                .font(.title2)
//                .fontWeight(.bold)
//                .padding(10)
//            Text(alertMessage ?? "").font(.body)
//                .padding(.horizontal)
//
//            Divider()
//             HStack(spacing: 0) {
//                Button {
//                    isPresented = false
//                } label: {
//                    Text(butttonTitle1 ?? "Ok")
//                        .font(.headline)
//                        .foregroundColor(.blue)
//                        .frame(maxWidth: .infinity)
//                }
//
//                if let onCancel = onCancel {
//                    Divider()
//                    Button {
//                        onCancel()
//                        isPresented = false
//                    } label: {
//                        Text(buttonTitle ?? "")
//                            .font(.headline)
//                            .foregroundColor(.red)
//                            .frame(maxWidth: .infinity)
//                    }
//                }
//            }
//            .frame(height: 50).frame(height: 50)
//        }
//        .frame(width: 320)
//        .background(Color.white)
//        .cornerRadius(16)
//        .shadow(radius: 15)
//    }
//}


import SwiftUI

struct ShowAlert: View {
    var alertMessage: String? = ""
    var title: String? = ""
    var butttonTitle1: String? = "Ok"
    var buttonTitle: String? = nil
    var onCancel: (() -> Void)?
    @Binding var isPresented: Bool
    
    @State private var animateIn = false
    @State private var pulseIcon = false

    var body: some View {
        VStack(spacing: 20) {
            ZStack {
                Circle()
                    .fill(Color.red.opacity(0.1))
                    .frame(width: 60, height: 60)
                    .scaleEffect(pulseIcon ? 1.2 : 1.0)
                
                Image(systemName: "exclamationmark.circle.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 28, height: 28)
                    .foregroundColor(.red)
            }
            .padding(.top, 25)
            .onAppear {
                withAnimation(.easeInOut(duration: 1.0).repeatForever(autoreverses: true)) {
                    pulseIcon = true
                }
            }

            VStack(spacing: 10) {
                Text(title ?? "Alert")
                    .font(.system(size: 22, weight: .bold))
                    .foregroundColor(.black)
                
                Text(alertMessage ?? "")
                    .font(.system(size: 16))
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 20)
            }
            HStack(spacing: 15) {
                Button {
                    closeWithAnimation()
                } label: {
                    Text(butttonTitle1 ?? "Ok")
                        .font(.headline)
                        .foregroundColor(buttonTitle == nil ? .white : .black.opacity(0.7))
                        .frame(maxWidth: .infinity)
                        .frame(height: 48)
                        .background(buttonTitle == nil ? Color.red.opacity(0.85) : Color(white: 0.94))
                        .cornerRadius(12)
                }
                
                if let secondTitle = buttonTitle {
                    Button {
                        onCancel?()
                        closeWithAnimation()
                    } label: {
                        Text(secondTitle)
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 48)
                            .background(Color.red.opacity(0.85))
                            .cornerRadius(12)
                    }
                }
            }
            .padding([.horizontal, .bottom], 25)
        }
        .frame(width: 300)
        .background(Color.white)
        .cornerRadius(24)
        .shadow(color: Color.black.opacity(0.15), radius: 20, x: 0, y: 10)

        .scaleEffect(animateIn ? 1 : 0.8)
        .opacity(animateIn ? 1 : 0)
        .onAppear {
            withAnimation(.spring(response: 0.4, dampingFraction: 0.7, blendDuration: 0)) {
                animateIn = true
            }
        }
    }
    private func closeWithAnimation() {
        withAnimation(.easeIn(duration: 0.2)) {
            animateIn = false
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            isPresented = false
        }
    }
}

struct ShowAlert_Previews: PreviewProvider {
    static var previews: some View {
        ShowAlert(isPresented: .constant(true))
    }
}
