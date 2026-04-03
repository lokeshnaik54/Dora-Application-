

import Foundation
import SwiftUI

struct DashBoard : Identifiable{
    let id = UUID()
    var title : String = ""
    var image :String = ""
    var destination : AnyView
}
