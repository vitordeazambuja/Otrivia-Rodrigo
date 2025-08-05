//
//  GameView.swift
//  Otrivia Rodrigo
//
//

import SwiftUI

struct GameView: View {
    @StateObject var viewModel = GameViewModel()
    
    var body: some View {
        NavigationStack{
            ZStack {
                GameColor.main.ignoresSafeArea()
                
                VStack {
                    Text(viewModel.questionProgressText)
                        .font(.custom("HankenGrotesk-Bold", size: 24))
                        .multilineTextAlignment(.center)
                        .padding()
                    
                    QuestionView(question: viewModel.currentQuestion)
                }
                .padding()
                .navigationBarHidden(true)
                .environmentObject(viewModel)
            }
            .navigationDestination(isPresented: .constant(viewModel.gameIsOver)) {
                ScoreView(viewModel: ScoreViewModel(correctGuesses: viewModel.correctGuesses, incorrectGuesses: viewModel.incorrectGuesses))
                    .navigationBarHidden(true)
             
            }
            
        }
    }
    
}


#Preview {
    GameView()
        .environmentObject(GameViewModel())
}
