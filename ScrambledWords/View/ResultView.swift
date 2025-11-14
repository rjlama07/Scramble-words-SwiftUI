//
//  ResultView.swift
//  ScrambledWords
//
//  Created by Ritesh jung lama on 15/11/2025.
//

import SwiftUI

struct ResultView: View {
    var questionLength:Int;
    var correctAnswer: Int;
    var body: some View {
        ZStack{
            Color.appBackground
            VStack{
                Text("\(correctAnswer) / \(questionLength) correct").foregroundStyle(.white).font(.system(size: 18,weight: .bold))
            }
        }.ignoresSafeArea()
    }
}

#Preview {
    ResultView(questionLength: 3, correctAnswer: 2)
}
