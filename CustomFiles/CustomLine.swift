//
//  CustomLine.swift
//  DoraApplication
//
//  Created by Gopal Kumar on 13/03/26.
//

import SwiftUI

struct CustomLine: View {
    var color : Color? = .black
    var body: some View {
        VStack{
            Rectangle()
                .frame(height: 1)
                .foregroundColor(color)
                .padding([.leading,.trailing],15)
        }

    }
}

struct CustomLine_Previews: PreviewProvider {
    static var previews: some View {
        CustomLine()
    }
}
