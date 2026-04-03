//
//  CustomTextField.swift
//  DoraApplication
//
//  Created by Gopal Kumar on 12/03/26.
//

import SwiftUI

struct CustomTextField: View {
    
    var title : String = ""
    var placeholder: String?
    var font: Font = .caption
    var forground : Color = .black
    var isMandatory : Bool = false
    var imageName : String?
    var isSystemImage : Bool = false
    var alignment : Alignment?
    var height: CGFloat = 44.0
    var width :CGFloat? = .infinity
    
    @Binding var text : String
    
    var body: some View {
        VStack(alignment: .leading,spacing: 5){
            HStack(spacing: 2){
                Text(title)
                    .font(.subheadline)
                    .foregroundColor(forground)
                if isMandatory{
                    Text("*")
                        .foregroundColor(Color.red)
                }
            }
            textField
        }
    }
    
    private var textField: some View {
        HStack {
            if let icon = imageName {
                if isSystemImage {
                    Image(systemName: icon)
                        .foregroundColor(.gray)
                        .frame(width: 20, height: 20)
                } else {
                    Image(icon)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 20, height: 20)
                }
            }
            
            TextField(placeholder ?? "", text: $text)
                .font(.body)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled(true)
        }
        .padding(12)
        .frame(maxWidth: width, minHeight: height)
        .background(
            Capsule()
                .fill(Color("text_background"))
        )
    }
}

struct CustomTextField_Previews: PreviewProvider {
    static var previews: some View {
        CustomTextField(text: .constant(""))
    }
}
