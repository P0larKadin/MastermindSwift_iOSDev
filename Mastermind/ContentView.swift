//
//  ContentView.swift
//  MastermindLab1
//
//  Created by COSC Student on 2026-01-16.
//

import SwiftUI

struct ContentView: View {
    @State var game = MasterMindModel(pegOptions: [.red, .yellow, .orange, .blue], numPegs: 4)
    
    var body: some View{
        VStack{
            //Title
            Divider().padding(25)
            Text("MasterMind").font(.custom("Didot", size: 40)).bold()
            Divider().padding(50)
            
            //Answer row
            view(for: game.answer)
            
            ScrollViewReader {
                proxy in ScrollView{
                    //Previous attempts
                    ForEach(game.attempts.indices, id: \.self){
                        index in view(for: game.attempts[index])
                    }
                    
                    //Active guess row
                    view(for: game.guess)
                    Color.clear
                        .frame(height: 50)
                        .id("Guess")
                }
                //Auto scroll when new guess made
                .onChange(of: game.attempts.count){                    withAnimation{
                        proxy.scrollTo("Guess", anchor: .bottom)
                    }
                }
            }
            Spacer()
            
            restartButton
        }
        .padding()
        
    }
    var guessButton: some View{
        Button("Guess"){
            withAnimation(){
                game.recordAttempt()
            }
        }
        .font(.system(size:25))
        .minimumScaleFactor(0.01)
    }
    
    var restartButton: some View{
        Button("Restart Game"){
            withAnimation(){
                game.restart()
            }
        }
        .font(.system(size: 30))
        .foregroundStyle(Color.gray)
        .bold()
        .minimumScaleFactor(5) //may need to adjust
    }
    
    // Guess Pegs //
    func view(for guessRow: PegRow) -> some View{
        HStack {
            ForEach(guessRow.pegs.indices, id: \.self){
                index in Circle()
                    //.aspectRatio(1, contentMode: .fit) //size
                    .overlay{
                        if guessRow.pegs[index] == PegRow.missing{
                            Circle()
                                .stroke(Color.gray)
                        }
                    }
                    .contentShape(Circle())
                    .aspectRatio(1, contentMode: .fit)
                    .foregroundStyle(guessRow.pegs[index])
                    .frame(width: 250.0 / CGFloat(getNumPegs()), height: 250.0 / CGFloat( getNumPegs()))
                    .onTapGesture{
                        if guessRow.kind == .guess{
                            game.changePegChoice(at: index)
                        }
                    }
            }
            MatchMakers(match: guessRow.matches)
                .overlay{
                    if guessRow.kind == .guess{
                        guessButton
                    }
                }
        }

    }
    func getNumPegs() -> Int{
        return game.numPegs
    }
}

//Currently a global func, may want to fix this in Lab 2
//func getNumPegs() -> Int{
 //   return game.numPegs
//}

#Preview {
    ContentView()
}


