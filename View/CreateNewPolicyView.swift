//
//  CreateNewPolicyView.swift
//  DoraApplication
//
//  Created by Gopal Kumar on 02/04/26.
//

import SwiftUI

struct CreateNewPolicyView: View {
    var body: some View {
        ZStack{
            VStack{
                CustomNavigation(title: "Policy")
            }
        }
    }
}

struct CreateNewPolicyView_Previews: PreviewProvider {
    static var previews: some View {
        CreateNewPolicyView()
    }
}
