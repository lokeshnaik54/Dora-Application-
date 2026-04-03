//  DoraApplicationApp.swift
//  DoraApplication
//
//  Created by Gopal Kumar on 12/03/26.
//


import SwiftUI

@main
struct DoraApplicationApp: App {
    @StateObject var appState = AppState()
    
    var body: some Scene {
        WindowGroup {
            NavigationStack{
                RootView()
                    .environmentObject(appState)
            }
        }
    }
    
    struct RootView: View {
        
        @EnvironmentObject var appState: AppState
        
        var body: some View {
            Group {
                if appState.isLoggedIn {
                    DashBoardView()
                } else {
                    LoginView()
                }
            }
        }
    }
}


