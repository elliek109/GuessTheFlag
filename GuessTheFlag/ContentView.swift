//
//  ContentView.swift
//  GuessTheFlag
//
//  Created by Student on 9/23/25.
//

import SwiftUI

struct ContentView: View {
    @State private var countries = ["Estonia", "France", "Germany", "Ireland", "Italy", "Nigeria", "Poland", "Spain", "UK", "Ukraine", "US"].shuffled()
    @State private var correctAnswer = Int.random(in: 0...2)
    @State private var animationAmount = 0.0
    @State private var score = 0
    @State private var flagOpacity = 1.0
    @State private var tappedFlag: Int? = nil
    
    @State private var showingScore = false
    @State private var scoreTitle = ""
    
    var body: some View {
        ZStack {
            LinearGradient(colors: [.blue, .black], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            
            VStack(spacing:30) {
                VStack {
                    Text("Tap the flag of")
                        .foregroundStyle(.white)
                        .font(.subheadline.weight(.heavy))
                    
                    Text(countries[correctAnswer])
                        .foregroundStyle(.white)
                        .font(.largeTitle.weight(.semibold))
                }
                
                ForEach(0..<3) { number in
                    Button {
                        withAnimation {
                            flagTapped(number)
                        }
                    } label: {
                        Image(countries[number])
                    }
                    .clipShape(.capsule)
                    .shadow(radius: 5)
                    .rotation3DEffect(.degrees(tappedFlag == number ? 360 : 0), axis: (x: 0, y: 1, z: 0))
                    .opacity(tappedFlag == nil || number == correctAnswer ? 1.0 : 0.5)
                }
            }
        }
        .alert(scoreTitle,isPresented: $showingScore) {
            Button("Continue", action: askQuestion)
        } message: {
            Text("Your score is \(score)")
        }
    }
    
    
    func flagTapped(_ number: Int) {
        tappedFlag = number
        animationAmount = 360
        
        if number == correctAnswer {
            scoreTitle = "Correct"
            score += 1
            flagOpacity = 1.0
        } else {
            scoreTitle = "Wrong"
            animationAmount = 0.33
        }
        
    showingScore = true
        
    }
func notTapped(_ number: Int) -> Double {
    if tappedFlag == nil || number == correctAnswer {
        return 1.0
    } else {
        return 0.33
        }
    }
    func askQuestion() {
        countries.shuffle()
        tappedFlag = nil
        correctAnswer = Int.random(in: 0...2)
        animationAmount = 0.0
        flagOpacity = 1.0
    }
}

#Preview {
    ContentView()
}
