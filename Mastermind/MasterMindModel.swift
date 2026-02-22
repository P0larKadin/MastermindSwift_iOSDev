//
//  MasterMindModel.swift
//  Mastermind
//
//  Created by Kadin Oake on 2026-01-30.
//

import SwiftUI

typealias Peg = Color

struct MasterMindModel {
    var answer: PegRow// = PegRow(kind: .answer) //Answer key
    var guess: PegRow// = PegRow(kind: .guess) //The current guess attempt
    var attempts: [PegRow] = [PegRow]() //Previous attempts
    var pegOptions: [Peg] //array of Valid peg Colors
    var numPegs: Int
    
    init(pegOptions: [Peg] = [.red, .green, .blue, .yellow], numPegs: Int = 4){ //Default peg colors if not set
        self.pegOptions = pegOptions
        self.numPegs = numPegs
        self.answer = PegRow(kind: .answer, numPegs: numPegs)
        self.guess = PegRow(kind: .guess, numPegs: numPegs)
        answer.randomize(from: pegOptions) //Randomize the answer key from array of valid colors
    }
    
    mutating func recordAttempt(){ //Mutating Functions allow you to change the struct's stuff
        if !guess.checkIfFull(){ return} //Wont allow you to guess if there are some empty pegs
        
        //Dont allow guess if same attempt was already made
        for a in attempts{
            let res: [Result] = guess.compareRows(against: a)
            if res.allSatisfy({$0 == .exact}){
                return
            }
        }
        
        var attempt = guess
        
        attempt.kind = .attempt(attempt.compareRows(against: answer)) //Check guess against the answer
        attempts.append(attempt)
    }
    
    //Change peg color in current guess
    mutating func changePegChoice(at index: Int){
        let currentPeg: Peg = guess.pegs[index]
        //let curPegIndex: Int = pegChoice.firstIndex(of: currentPeg)! // Sets to Null if cant
        if let curPegIndex: Int = pegOptions.firstIndex(of: currentPeg){ //index of the current color shown in guess
            guess.pegs[index] = pegOptions[(curPegIndex + 1) % pegOptions.count] //Chnange peg color to next valid peg
        }else{
            guess.pegs[index] = pegOptions.first ?? PegRow.missing //Current color isnt valid, default to first valid color or if no valid colors set, empty peg
        }
    }
    
    mutating func restart(){
        attempts.removeAll()
        
        numPegs = Int.random(in: 3...6)
        answer = PegRow(kind: .answer, numPegs: numPegs)
        answer.randomize(from: pegOptions)
        guess.pegs = Array(repeating:PegRow.missing, count: numPegs)
    }
    
}

struct PegRow{
    var kind: Kind //Answer pegs, guess pegs, attempt pegs, etc.
    var numPegs: Int
    var pegs: [Peg] //= Array(repeating:PegRow.missing, count: 4)
    static let missing: Peg = .clear //Empty guess
    
    init (kind: Kind, numPegs: Int){
        self.kind = kind
        self.numPegs = numPegs
        self.pegs = Array(repeating:PegRow.missing, count: numPegs)
        
    }
    
    enum Kind : Equatable{
        case answer
        case guess
        case attempt([Result])
    }
    
    //Randomly sets a row of pegs
    mutating func randomize(from pegChoices:[Peg]){
        for index in pegs.indices{
            pegs[index] = pegChoices.randomElement() ?? PegRow.missing
        }
    }
    
    var matches: [Result] {
       switch kind{
           case .attempt(let matches) : return matches
            //case .answer, .guess: return []
           default : return[]
       }
    }
    
    //Compare two rows of pegs to see if there are any matches
    func compareRows(against rowToCompare: PegRow) -> [Result] {
        var results: [Result] = Array(repeating: .noMatch, count: pegs.count)
        var pegsToCompare = rowToCompare.pegs
        
        for index in pegs.indices.reversed(){ //reverse so you can remove elements
            if pegsToCompare.count > index, pegsToCompare[index] == pegs[index] {
                //Exact match found
                results[index] = .exact
                pegsToCompare.remove(at: index)
            }
        }
        
        for index in pegs.indices {
            if results[index] != .exact {
                if let i = pegsToCompare.firstIndex(of: pegs[index]) {
                    
                    results[index] = .wrongPos
                    pegsToCompare.remove(at: i)
                }
            }
        }
        
        return results
        
    }
    
    func checkIfFull() -> Bool{
        for peg in pegs{
            if peg == .clear{
                return false
            }
        }
        return true
    }
}

