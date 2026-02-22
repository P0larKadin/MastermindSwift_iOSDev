//
//  PegChooser.swift
//  Mastermind
//
//  Created by Kadin Oake on 2026-02-09.
//

import SwiftUI
struct PegChooser: View {
    //@Binding var selection:Int
    //@Binding var game:MasterMindModel //Higly dependant on MasterMindModel (pass in choices and onChoose() instead)
    var choices: [Peg]
    var onChoose: (Peg) -> Void
    
    var body: some View {
        HStack{
            ForEach(choices, id: \.self){
                peg in Button{
                    //game.setGuessPeg(peg, at:selection)
                    //selection = (selection + 1) % game.masterCode.pegs.count
                    onChoose(peg)
                } label: {
                    //PegView(peg:peg)
               }
           }
        }
    }
}
