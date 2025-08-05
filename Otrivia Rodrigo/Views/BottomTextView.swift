//
//  BottomTextView.swift
//  Otrivia Rodrigo
//
//  Created by Vitor de Azambuja on 23/07/25.
//

import SwiftUI

struct BottomTextView: View {
    let str : String
    
    var body: some View {
        Spacer()
        Text(str)
            .font(.custom("HankenGrotesk-Semibold",size: 32))
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding(.horizontal,100)
            .padding(.vertical,10)
            .background(GameColor.accent)
            .cornerRadius(12)
        Spacer()
    }
}

#Preview {
    BottomTextView(str: "Test")
}
