//
//  ScoreViewModel.swift
//  Otrivia Rodrigo
//
//  Created by Vitor de Azambuja on 29/07/25.
//

import Foundation

struct ScoreViewModel {
    let correctGuesses: Int
    let incorrectGuesses: Int
    
    var percentage: Int{
        (correctGuesses * 100 / (correctGuesses + incorrectGuesses))
    }
}
