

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


