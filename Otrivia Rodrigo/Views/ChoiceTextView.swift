//
//  ChoiceTextView.swift
//  Otrivia Rodrigo
//
//  Created by Vitor de Azambuja on 20/07/25.
//

import SwiftUI

struct ChoiceTextView: View {
    let choiceText : String

    var body: some View {
        Text(choiceText)
            .font(.custom("HankenGrotesk-Regular",size:18))
            .bold()
            .padding()
            .foregroundColor(.white)
            .multilineTextAlignment(.center)
            .frame(maxWidth: .infinity)
            .cornerRadius(10)
    }
}

#Preview {
    ChoiceTextView(choiceText: "Choice Text!")
}
