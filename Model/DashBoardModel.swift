//
//  DashBoardModel.swift
//  DoraApplication
//
//  Created by Gopal Kumar on 02/04/26.
//

import Foundation
import SwiftUI

struct DashBoard : Identifiable{
    let id = UUID()
    var title : String = ""
    var image :String = ""
    var destination : AnyView
}
