//
//  Match.swift
//  Mastermind
//
//  Created by Kadin Oake on 2026-02-05.
//

import SwiftUI
enum Result{
    case exact
    case wrongPos
    case noMatch
}

struct MatchMakers: View {
    var match: [Result]
    var body: some View{
        HStack{ VStack{
            HStack{
                
                if match.count > 0 {matchMaker(peg: 0)}
                if match.count > 2 {matchMaker(peg: 2)}
                if match.count > 4 {matchMaker(peg: 4)}
            }
            HStack{
                if match.count > 1 {matchMaker(peg: 1)}
                if match.count > 3 {matchMaker(peg: 3)}
                if match.count > 5 {matchMaker(peg: 5)}
            }
        }}
        .padding(40)
    }
    
    func matchMaker(peg: Int) -> some View{
        let matchCount: Int = match.count{$0 == .exact}
        
        let foundCount: Int = match.count{$0 != .noMatch}
        
        return RoundedRectangle(cornerRadius: 3)
        //.aspectRatio(1, contentMode: .fit)
        //.foregroundStyle(matchCount > peg ? Color.primary: Color.clear)
            .fill(matchCount > peg ? Color.primary: Color.clear)
            .stroke(foundCount > peg ? Color.primary: Color.clear, lineWidth: 2)
            .frame(width: 50 / CGFloat(match.count), height: 50 / CGFloat(match.count))
    }
}

#Preview {
    MatchMakers(match: [.exact, .wrongPos, .exact, .noMatch])
}
