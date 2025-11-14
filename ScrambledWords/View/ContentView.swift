//
//  ContentView.swift
//  ScrambledWords
//

import SwiftUI
import Foundation



struct ContentView: View {
  

    @State var inputLetter: [LetterModel] = []
    @State var currentQuestionIndex: Int = 0
    @State var showResult: Bool = false
  
    @State var question:[QuestionModel] = [
        QuestionModel(image: "apple", answer: "APPLE"),
        QuestionModel(image: "banana", answer: "BANANA"),
        QuestionModel(image: "orange", answer: "ORANGE"),
    ]
    
    var currentQuestion: QuestionModel{
        question[currentQuestionIndex]
    }
    
    var hasComplete: Bool{
        inputLetter.count == currentQuestion.options.count
    }
    var isCorrectAnswer: Bool{
        inputLetter.map{
            letter in
            letter.letter
        }.joined() == currentQuestion.answer
    }
  @State var score: Int = 0;

    var body: some View {
        
        GeometryReader{proxy in
            ZStack {
                Color.appBackground.ignoresSafeArea()
                VStack {
                    VStack {
                        Spacer()
                        Image(currentQuestion.image).resizable().frame(width: 100,height: 100)
                        Spacer()
                        HStack{
                            ForEach(Array(inputLetter.enumerated()),id: \.0){index,letter in
                                VStack{
                                    LetterView(character: letter.letter)
                                    Rectangle().fill(.white).frame(width: 25,height: 2)
                                }.onTapGesture{
                                    inputLetter.remove(at: index)
                                    
                                }
                            }
                           
                        }
                    }.padding(.bottom,16).frame(
                        width: proxy.size.width * 0.9, height: proxy.size.width * 0.9
                    ).overlay {
                        RoundedRectangle(cornerRadius: 10).stroke(Color.border, lineWidth: 2)
                    }
                    Text("Score \(score)").foregroundStyle(.white).font(.system(size: 15)).padding(.top)
                    
                    HStack{
                        ForEach(currentQuestion.options,id: \.self.index) {option in
                            LetterView(character: option.letter).onTapGesture {
                                withAnimation(.spring){
                                    
                                    inputLetter.append(option)
                                    if(inputLetter.count == currentQuestion.options.count)
                                    {
                                        
                                        if(isCorrectAnswer)
                                        {
                                            score += 1
                                        }
                                        
                                        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                                            // Code after 1 second
                                            inputLetter = []
                                            if(currentQuestionIndex == question.count-1)
                                            {
                                                showResult = true;
                                                
                                                
                                                return
                                            }
                                            currentQuestionIndex += 1
                                        }
                                    }
                                    
                                }
                            }
                        }

                    }
                }
                if(hasComplete)
                {
                    VStack{
                        Image(isCorrectAnswer ? .tick : .cross)
                    }.frame(width: proxy.size.width,height: proxy.size.height).background(.black.opacity(0.4))
                }
            }.sheet(isPresented: $showResult) {
                currentQuestionIndex = 0
                score = 0
                
            } content: {
                ResultView(questionLength: question.count, correctAnswer: score)
            }

        }
    }
}

#Preview {
    ContentView()
}

struct LetterView: View {
    let character: String;
    var body: some View {
        Text(character).font(.system(size: 15,weight: .semibold)).frame(width: 30,height: 30).foregroundStyle(.white)
            .background(.white.opacity(0.4)).clipShape(RoundedRectangle(cornerRadius: 8))
    }
}
