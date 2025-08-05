//
//  Question.swift
//  Otrivia Rodrigo
//
//  Created by Vitor de Azambuja on 20/07/25.
//
struct Question: Hashable{
    let questionText: String
    let possibleAnswers: [String]
    let correctAnswerIndex: Int
    
    static var allQuestions = [
        Question(questionText: "What’s Olivia’s weird pre-show ritual?", possibleAnswers: ["Screaming into a pillow","Jumping up and down","Drinking pickle juice","Eating a banana"], correctAnswerIndex: 1),
        Question(questionText: "What weird talent does Olivia claim to have?", possibleAnswers: ["Cracking her toes loudly","Licking her elbow","Doing a backflip","Reciting the alphabet backward"], correctAnswerIndex: 0),
        Question(questionText: "What was Olivia Rodrigo’s debut single?", possibleAnswers: ["good 4 u","drivers license","deja vu","traitor"], correctAnswerIndex: 1),
        Question(questionText: "How old was Olivia when she released SOUR?", possibleAnswers: ["17","18","19","20"], correctAnswerIndex: 1),
        Question(questionText: "Which song did Olivia write in just 20 minutes?", possibleAnswers: ["traitor","1 step forward, 3 steps back","deja vu","drivers license"], correctAnswerIndex: 2),
        Question(questionText: "What instrument is often associated with Olivia's early songwriting process?", possibleAnswers: ["Piano","Ukulele","Acoustic guitar","Violin"], correctAnswerIndex: 2),
        Question(questionText: "Which instrument does Olivia play in happier?", possibleAnswers: ["Guitar","Violin","Drums","Piano"], correctAnswerIndex: 3),
        Question(questionText: "What’s the opening track of SOUR?", possibleAnswers: ["drivers license","traitor","1 step forward, 3 steps back","brutal"], correctAnswerIndex: 3),
        Question(questionText: "What year did Olivia win her first Grammy?", possibleAnswers: ["2021","2022","2023","2024"], correctAnswerIndex: 1),
        Question(questionText: "Which city was Olivia Rodrigo born in?", possibleAnswers: ["Los Angeles, CA","San Diego, CA","Murrieta, CA","Anaheim, CA"], correctAnswerIndex: 2)
    ]
}
