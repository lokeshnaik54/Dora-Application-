
import SwiftUI

struct CustomRadioButton: View {
    let title: String
    let isSelected: Bool
    let action: (() -> Void )?
    
    var body: some View {
        Button(action: action!) {
            HStack(spacing: 10) {
                ZStack {
                    Circle()
                        .stroke(Color.gray, lineWidth: 1.5)
                        .frame(width: 22, height: 22)
                    
                    if isSelected {
                        Circle()
                            .fill(Color.black)
                            .frame(width: 12, height: 12)
                    }
                }
                
                Text(title)
                    .font(.system(size: 18))
                    .foregroundColor(Color.gray.opacity(0.6))
            }
        }
        .buttonStyle(.plain)
    }
}

struct CustomRadioButton_Previews: PreviewProvider {
    static var previews: some View {
        CustomRadioButton(title: "", isSelected: false, action:{
            
        })
    }
}
