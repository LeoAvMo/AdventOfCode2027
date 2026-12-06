//
//  Day1.swift
//  MyTool
//
//  Created by Leonardo Av. Molina on 03/12/2026.
//

import Playgrounds
import Foundation




func readFile(fileName: String = "input.txt", filePath: String = #filePath) {
    // Reading path
    let fileURL = URL(filePath: filePath)
        .deletingLastPathComponent()
        .appending(path: fileName, directoryHint: .notDirectory)
    
    // Open file
    guard freopen(fileURL.path(percentEncoded: false), "r", stdin) != nil else {
        print("Could not open \(fileURL.path(percentEncoded: false))")
        return
    }
}

func makeFrequenciesTable() -> [Int:Int] {
    var frequencies: [Int:Int] = [:]
    
    // Saving each number's frequency in the dictionary
    while let line = readLine() {
        guard let number = Int(line) else { continue }
        
        if frequencies[number] != nil { // Number is dictionary
            frequencies[number]! += 1
        } else {    // Registering number in dictionary
            frequencies[number] = 1
        }
    }
    return frequencies
}

func findMax(frequencies: inout [Int:Int]) -> Int {
    var max: Int = 0
    for (k, v) in frequencies {
        guard max != 0 else {
            max = k
            continue
        }
        
        if v > frequencies[max]! {
            max = k
        }
    }
    
    frequencies[max] = 0

    return max
}

func findMin(frequencies: inout [Int:Int]) -> Int {
    var min: Int = 0
    for (k, v) in frequencies {
        guard min != 0 else {
            min = k
            continue
        }
        
        if v < frequencies[min]! {
            min = k
        }
    }
    
    frequencies[min] = Int.max

    return min
}

// O(n) time
// O(n) memory
func dayOne() -> Int {
    
    readFile()
    
    var frequencies = makeFrequenciesTable()
    
    var result = 1
    
    // Getting and multiplying 3 most frequent numbers
    for _ in 0..<3 {
        result *= findMax(frequencies: &frequencies)
    }
    
    return result
    
}

func dayOnePartTwo(fileName: String = "input.txt") -> Int {
    
    readFile()
    
    var frequencies = makeFrequenciesTable()
    
    var result = 1
    
    for _ in 0..<3 {
        result *= findMin(frequencies: &frequencies)
    }
    
    return result
}

#Playground {
    print(dayOne())
    print(dayOnePartTwo())
}
