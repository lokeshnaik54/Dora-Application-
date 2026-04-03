//
//  CustomButton.swift
//  DoraApplication
//
//  Created by Gopal Kumar on 13/03/26.
//

import SwiftUI

struct CustomButton: View {
    var title: String = "Click Me"
    var hasBorder: Bool = false
    var accentColor: Color = .black
    var width :CGFloat = .infinity
    var hight : CGFloat = 50
    var font:Font = .headline
    var action: () -> Void = {}
    var forgroundColor :Color?
    var body: some View {
        Button(action: action) {
            Text(title)
                .foregroundColor(forgroundColor)
                .font(font)
                .fontWeight(.semibold)
                .padding(.vertical, 12)
                .frame(maxWidth: width,maxHeight: hight)
                .background(hasBorder ? Color.clear : accentColor)
                .overlay{
                    if hasBorder{
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(accentColor)
                    }
                }
                .foregroundColor(hasBorder ? accentColor : .white)
                .cornerRadius(40)
            
        }
    }
    
}

struct CustomButton_Previews: PreviewProvider {
    static var previews: some View {
        CustomButton()
    }
}
