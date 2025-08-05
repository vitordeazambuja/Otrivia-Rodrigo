//
//  QuestionView.swift
//  Otrivia Rodrigo
//
//  Created by Vitor de Azambuja on 28/07/25.
//

import SwiftUI

struct QuestionView: View {
    
    @EnvironmentObject var viewModel: GameViewModel
    let question: Question
    
    var body: some View {
        VStack{
            Text(question.questionText)
                .font(.custom("HankenGrotesk-Semibold",size: 32))
                .multilineTextAlignment(.center)
            VStack(spacing: 32){
                ForEach(question.possibleAnswers.indices, id: \.self){ answerIndex in
                    Button(action: {
                        print("Tapped on option with the text:\(question.possibleAnswers[answerIndex])")
                        viewModel.makeGuess(atIndex: answerIndex)
                    }) {
                        ChoiceTextView(choiceText: question.possibleAnswers[answerIndex])
                            .background(viewModel.color(forOptionIndex: answerIndex))
                            .cornerRadius(10)
                    }
                    .disabled(viewModel.guessWasMade)
                }
            }
            Spacer()
            Button(action: {viewModel.displayNextScreen()}){
                BottomTextView(str: "Next")
            }
            .padding(.bottom,20)
            .opacity(viewModel.guessWasMade ? 1 : 0)
            .disabled(!viewModel.guessWasMade)
        }
    }
}

#Preview {
    QuestionView(question: Game().currentQuestion)
        .environmentObject(GameViewModel())
}
