////
////  AppTabBar.swift
////  DoraApplication
////
////  Created by Gopal Kumar on 02/04/26.

import SwiftUI

struct CustomTabBarView: View {
    
    let tabs: [TabBarItem]
    @Binding var selection: TabBarItem
    @Namespace private var namespace
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(tabs, id: \.self) { tab in
                tabItem(tab)
            }
        }
        .padding(8)
        .background(
            RoundedRectangle(cornerRadius: 25)
                .fill(Color.white)
                .shadow(color: .black.opacity(0.1), radius: 15, y: 5)
        )
        .padding(.horizontal, 20)
        .padding(.bottom, 10)
    }
}

// MARK: - Tab Item
extension CustomTabBarView {
    
    private func tabItem(_ tab: TabBarItem) -> some View {
        Button {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                selection = tab
            }
        } label: {
            VStack(spacing: 4) {
                
                Image(systemName: tab.iconName)
                    .font(.system(size: 20, weight: .semibold))
                
                Text(tab.title)
                    .font(.system(size: 12, weight: .medium))
            }
            .foregroundColor(selection == tab ? .white : .gray)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 10)
            .background(
                ZStack {
                    if selection == tab {
                        RoundedRectangle(cornerRadius: 18)
                            .fill(tab.color)
                            .matchedGeometryEffect(id: "TAB", in: namespace)
                    }
                }
            )
        }
    }
}





//
//import SwiftUI
//import Foundation
//
//struct CustomTabBarView: View {
//    let tabs:[TabBarItem]
//    @Binding var selection:TabBarItem
//    var body: some View {
//        tabBarVision
//    }
//}
//
//struct AppTabBar_Previews: PreviewProvider {
//    static let tabs:[TabBarItem] = [
//        .home,.favorites,.profile
//    ]
//    static var previews: some View {
//        VStack{
//            Spacer()
//            CustomTabBarView(tabs: tabs, selection: .constant(tabs.first!))
//        }
//    }
//}
//
//extension CustomTabBarView {
//    private var tabBarVision: some View{
//
//        HStack{
//            ForEach(tabs,id: \.self) { tab in
//                tabView(tab: tab)
//                    .onTapGesture {
//                        switchToTab(tab: tab)
//                    }
//            }
//        }.frame(height: 60)
//        .padding(.vertical, 6)
//        .background(
//            Color.white
//                .ignoresSafeArea(.container, edges: .bottom)
//        )
//        .cornerRadius(20)
//        .shadow(color: Color.black.opacity(0.10), radius: 10, y: 0)
//        .padding(.horizontal,20)
//        .padding(.bottom,1)
//    }
//
//    private func switchToTab(tab:TabBarItem){
//        withAnimation {
//            selection = tab
//        }
//    }
//}
//
//extension CustomTabBarView {
//
//    private func tabView(tab:TabBarItem)->some View{
//        VStack{
//            Image(systemName: tab.iconName)
//                .font(.title2)
//            if selection != tab {
//                Text(tab.title)
//                    .font(.system(size: 15,weight:.none,design: .rounded))
//            }else{
//                Text(tab.title)
//                .font(.system(size: 15,weight: .bold,design: .rounded))
//            }
//        }
//        .foregroundColor(selection == tab ? tab.color : Color.gray)
//        .padding(.vertical,8)
//        .frame(maxWidth: .infinity)
//        .background(
//            ZStack{
//                if selection == tab {
//                    RoundedRectangle(cornerRadius: 10)
//                        .fill(tab.color.opacity(0.2))
//                        .padding(.horizontal)
//                        .padding(.vertical,2)
//                }
//            }
//        )
//        .clipShape(RoundedRectangle(cornerRadius: 15))
//        .cornerRadius(10)
//    }
//}
