//
//  WelcomeView.swift
//  Otrivia Rodrigo
//
//  Created by Vitor de Azambuja on 23/07/25.
//

import SwiftUI

struct WelcomeView: View {

    var body: some View {
        NavigationStack{
            ZStack{
                GameColor.main.ignoresSafeArea()
                VStack{
                    Spacer()
                    Text("OTRIVIA RODRIGO")
                        .font(.custom("HankenGrotesk-Black", size: 60))
                        .foregroundColor(GameColor.accent)
                        .multilineTextAlignment(.center)
                        .padding()
                    Spacer()
                    Text("Select the correct answers to the following questions")
                        .font(.custom("HankenGrotesk-Regular",size: 32))
                        .foregroundColor(GameColor.black)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal,32)
                    Spacer()
                    NavigationLink(destination: GameView(),
                                   label: {
                                    BottomTextView(str: "START")
                                })
                    .padding(.bottom,200)
                    Spacer()
                }
            }
        }
    }
}

#Preview {
    WelcomeView()
}
