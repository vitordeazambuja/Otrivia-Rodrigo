//
//  ScoreView.swift
//  Otrivia Rodrigo
//
//  Created by Vitor de Azambuja on 29/07/25.
//

import SwiftUI

struct ScoreView: View {
    let viewModel: ScoreViewModel
    
    var body: some View {
        NavigationStack{
            ZStack{
                GameColor.main.ignoresSafeArea()
                VStack{
                    VStack{
                        Text("Final Score:")
                            .font(.custom("HankenGrotesk-Regular",size: 30))
                        Text("\(viewModel.percentage) %")
                            .font(.custom("HankenGrotesk-Bold",size: 60))
                    }
                    .padding(.top,80)
                    .multilineTextAlignment(.center)
                    Spacer()
                    VStack{
                        Text("\(viewModel.correctGuesses) ✅")
                        Text("\(viewModel.incorrectGuesses) ❌")
                    }
                    .font(.custom("HankenGrotesk-Regular",size: 32))
                    Spacer()
                    NavigationLink(destination: GameView(),
                                   label: {
                        BottomTextView(str: "Re-take Quiz")
                    })
                }
                .padding()
                .navigationBarHidden(true)
            }
        }
    }
}

#Preview {
    ScoreView(viewModel: ScoreViewModel(correctGuesses: 7, incorrectGuesses: 3))
}
