//
//  Day2.swift
//  MyTool
//
//  Created by Leo A.Molina on 04/12/26.
//

import Playgrounds
import Foundation

func dayTwo() -> Int {
    readFile()
    
    
    let trail: [Character] = [
        Character("r"),
        Character("o"),
        Character("y"),
        Character("g"),
        Character("b"),
        Character("v")
    ]
    
    var total: Int = 0
    var steps: Int = 1
    var i: Int = 0
    var j: Int = 0
    
    while true {
        let c = getchar()
        if c == EOF { break }
        
        let ch = Character(UnicodeScalar(UInt8(c)))
        guard trail.contains(ch) else { continue }
        
        j = i + 1
        
        if j == 6 {
            j = 0
        }
        
        while trail[j] != ch {
            j += 1
            steps += 1
            if j == 6 {
                j = 0
            }
        }
        
        total += steps
        steps = 1
        i = j
    }
    
    return total
}

struct PriorityChar {
    let char: Character
    let priority: Int
    
    init(char: Character) {
        self.char = char
        switch char {
            case Character("r"):
                self.priority = 1
            case Character("v"):
                self.priority = 2
            case Character("b"):
                self.priority = 3
            case Character("g"):
                self.priority = 4
            case Character("y"):
                self.priority = 5
            case Character("o"):
                self.priority = 6
            default:
                self.priority = 0
        }
    }
}

func dayTwoPartTwo() -> Int {
    readFile()
    
    var newPath: [PriorityChar] = []
    var total: Int = 0
    var steps: Int = 1
    var i: Int = 0
    var j: Int = 0
    
    while true {
        let c = getchar()
        if c == EOF { break }
        
        let ch = Character(UnicodeScalar(UInt8(c)))
        if ch == "\n" { break }
        
        newPath.append(PriorityChar(char: ch))
    }
    
    // Descending by priority
    newPath = newPath.sorted { $0.priority < $1.priority }
    let trail: [Character] = [
        Character("r"),
        Character("o"),
        Character("y"),
        Character("g"),
        Character("b"),
        Character("v")
    ]
    
    for c in newPath {
        j = i + 1
        
        if j == 6 {
            j = 0
        }
        
        while trail[j] != c.char {
            j += 1
            steps += 1
            if j == 6 {
                j = 0
            }
        }
        
        total += steps
        steps = 1
        i = j
    }
    
    return total
}

#Playground {
    print(dayTwo())
    print(dayTwoPartTwo())
}
