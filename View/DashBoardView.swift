//
//  DashBoardView.swift
//  DoraApplication
//
//  Created by Gopal Kumar on 16/03/26.
//

import SwiftUI

struct DashBoardView: View {
    @State var showAlert : Bool = false
    @State var errorMessage : String = ""
    @State var tabSelection:TabBarItem = .home;    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var appState: AppState

    let items:[DashBoard] = [
        DashBoard(title: "View Policy Details ", image:"viewPolicy_Image",destination: AnyView(ViewPolicyDetailsView())),
        DashBoard(title: "Create New Policy", image:"createPolicy_Image",destination: AnyView(CreateNewPolicyView())),
        DashBoard(title: "Retrieve Quote", image:"retrieve_image",destination: AnyView(RetriveQuoteView())),
        DashBoard(title: "Renewal Quote", image:"renewal_Image",destination: AnyView(RenewalQuoteView())),
        DashBoard(title: "Retrieve Submit Application", image:"retrivesubmit_Image",destination: AnyView(RetriveSubmitApplicationView())),
        DashBoard(title: "Unbound Policy", image:"unboundPolicy_image",destination: AnyView(UnboundPolicyView()))
    ]

    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {
        ZStack{
            Color("bg_color")
                .ignoresSafeArea()
            VStack{
                CustomNavigation(title: "DashBoard",rightImage: "logout") {
                    showAlert = true
                    errorMessage = "Are You Sure You Want To Logout "
                }
                VStack{
                    tabView
                }

            }
            .navigationBarBackButtonHidden(true)

            if showAlert {
                Color.black.opacity(0.2)
                    .ignoresSafeArea()
                ShowAlert(alertMessage: errorMessage, title: "Alert", butttonTitle1: "No",buttonTitle: "Yes",onCancel: {
                    LoginResponseData.logout()
                    appState.logout()
                    dismiss()
                }, isPresented: $showAlert)
                .onTapGesture {
                    showAlert = false
                }
            }
        }

    }

    private var gridView:some View{
        ScrollView{
            LazyVGrid(columns: columns, spacing: 20) {
                ForEach(items) { item in
                    NavigationLink(destination: item.destination) {
                        VStack(spacing: 10) {
                            Image(item.image)
                                .resizable()
                                .frame(width: 50, height: 50)
                                .foregroundColor(.blue)
                            Text(item.title)
                                .font(.subheadline)
                                .foregroundColor(.black)
                        }
                        .frame(maxWidth: .infinity, minHeight: 120)
                        .background(Color.white)
                        .cornerRadius(15)
                        .shadow(color: Color.black.opacity(0.10), radius: 10, y: 0)
                        .padding(.horizontal,15)
                    }
                }
            }
            .padding()
        }
    }
    private var tabView:some View{
        CustomTabBarContenerView(selection: $tabSelection) {
            gridView
                .tabBarItem(tab:.home, selection: $tabSelection)
            Color.pink
                .tabBarItem(tab: .favorites, selection: $tabSelection)
            gridView
                .background(
                    LinearGradient(colors: [.orange,.white,.green], startPoint: .topLeading, endPoint: .bottomTrailing)
                )
                .tabBarItem(tab: .profile, selection: $tabSelection)
        }
    }
}

struct DashBoardView_Previews: PreviewProvider {
    static var previews: some View {
        DashBoardView()
    }
}
