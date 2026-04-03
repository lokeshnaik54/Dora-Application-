//
//  CustomNavigation.swift
//  DoraApplication
//
//  Created by Gopal Kumar on 13/03/26.
//

import SwiftUI

struct CustomNavigation: View {
    var title: String = ""
    var leftImage: String?
    var rightImage: String?
    var alignment : Alignment?
    var action  : (() -> Void)?
    var color : Color?
    var height : CGFloat?
    var width : CGFloat?
    var backGroundColor:Color?
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
            Text(title)
                .font(.system(size: 24, weight: .bold))
                .foregroundColor(.blue)
                .frame(maxWidth: width,maxHeight: height, alignment: .center)
            HStack {
                if let left = leftImage {
                    Button(action: {
                        if action != nil {
                            action?()
                        }else{
                            dismiss()
                        }
                    }) {
                        Image(systemName: left)
                            .frame(width: 35,height: 35)
                    } .frame(alignment: alignment ?? Alignment.leading)
                        .foregroundColor(color ?? Color.black)
                        .background(color ?? Color.white)
                        .cornerRadius(40)
                }
                Spacer()
                if let right = rightImage {
                    Button(action: {
                        if action != nil {
                            action?()
                        }else{
                            dismiss()
                        }
                    })
                    {
                      Image(right)
                            .resizable()
                            .frame(width: 25,height: 25)
                    }
                    .frame(alignment: alignment ?? Alignment.trailing)
                }
            }
            .padding(.horizontal)
            .frame(height: 44)
        }.frame(alignment: alignment ?? Alignment.topLeading)
    }
}

struct CustomNavigation_Previews: PreviewProvider {
    static var previews: some View {
        CustomNavigation(leftImage: "arrow.left", alignment: .leading)
    }
}
