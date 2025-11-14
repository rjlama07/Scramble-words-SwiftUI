//
//  QuestionModel.swift
//  ScrambledWords
//
//  Created by Ritesh jung lama on 15/11/2025.
//
import Foundation

struct QuestionModel: Identifiable{
    var id = UUID()
    var image: String
    var answer: String
    var options: [LetterModel]
    
    init(image: String, answer: String) {
        self.image = image
        self.answer = answer
        // Shuffle once during initialization
        self.options = answer.enumerated().map { (index, char) in
            LetterModel(index: index, letter: String(char))
        }.shuffled()
    }
}
