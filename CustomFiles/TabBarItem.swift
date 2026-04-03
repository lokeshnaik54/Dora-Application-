//
//  TabBarItem.swift
//  DoraApplication
//
//  Created by Gopal Kumar on 02/04/26.
//
import SwiftUI
import Foundation



enum TabBarItem : Hashable {
    case home,favorites,profile
    var iconName : String{
        switch self {
        case .home: return "house"
        case .favorites: return "heart"
        case .profile: return "person"
        }
    }
    
    var title : String {
        switch self {

        case .home:return "Home"
        case .favorites:return "Favorites"
        case .profile:return "Profile"
        }
    }
    var color : Color{
        switch self {
        case .home:return Color.blue
        case .favorites:return Color.blue
        case .profile:return Color.blue
        }
    }
}



