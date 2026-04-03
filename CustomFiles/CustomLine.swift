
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
