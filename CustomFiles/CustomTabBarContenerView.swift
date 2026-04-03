//
//  CustomTabBarConerView.swift
//  DoraApplication
//
//  Created by Gopal Kumar on 02/04/26.
//

import SwiftUI

struct CustomTabBarContenerView <Content:View> : View {
    @Binding var selection :TabBarItem
    let content:Content
    @State private var tabs:[TabBarItem]=[]
    
    init(selection: Binding<TabBarItem>,@ViewBuilder content: () -> Content) {
        self._selection = selection
        self.content = content()
    }
    var body: some View {
        VStack(spacing: 0){
            ZStack {
                content
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
            CustomTabBarView(tabs: tabs, selection: $selection)
        }
        .onPreferenceChange(TabBarItemPreferenceKey.self) { value in
            self.tabs = value
        }
    }
}

struct CustomTabBarConerView_Previews: PreviewProvider {
    static let tabs:[TabBarItem] = [
        .home,.favorites,.profile    ]
    static var previews: some View {
        CustomTabBarContenerView(selection: .constant(tabs.first!)){
            
        }
    }
}

