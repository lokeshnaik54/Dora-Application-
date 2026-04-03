//
//  CustomCheckBox.swift
//  DoraApplication
//
//  Created by Gopal Kumar on 16/03/26.
//

import SwiftUI

struct CustomCheckBox: View {
    
   @State var checkBox: Bool
        
        var body: some View {
            HStack{
                
                Button {
                    self.checkBox.toggle()
                } label: {
                    Image(systemName: checkBox ? "CheckedBoxMarked" : "UnCheckedBox")
                        .foregroundColor(checkBox ? .blue : .gray)
                        .font(.system(size: 24))
                        .border(.black,width: 30)
                }
            }
        }
    }

struct CustomCheckBox_Previews: PreviewProvider {
    static var previews: some View {
        CustomCheckBox(checkBox: true)
    }
}
