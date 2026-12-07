//
//  Day3.swift
//  MyTool
//
//  Created by Leo A.Molina on 06/12/26.
//

import Foundation
import Playgrounds

func isInBounds(_ square: inout [[Int]], n: Int, m: Int) -> Bool {
    for coord in square {
        if coord[0] >= n || coord[1] >= m {
            return false
        }
    }

    return true
}

func moveDirections(_ square: inout [[Int]]) {
    
    square = [
        square[0],
        [square[1][0], square[1][1] + 1],
        [square[2][0] + 1, square[2][1]],
        [square[3][0] + 1, square[3][1] + 1]
    ]
}

func checkSquares(_ grid: inout [[Bool]], i: Int, j: Int) -> Int{
    
    let current = [i,j]
    
    var currentSquare: [[Int]] = [
        current,                          // Top left corner
        [current[0], current[1] + 1],     // Top right corner
        [current[0] + 1, current[1]],     // Bottom left cornet
        [current[0] + 1, current[1] + 1], // Bottom right
    ]
    
    var total = 0
    
    while isInBounds(&currentSquare, n: grid.count, m: grid[0].count) {
        if grid[currentSquare[0][0]][currentSquare[0][1]] &&
            grid[currentSquare[1][0]][currentSquare[1][1]] &&
            grid[currentSquare[2][0]][currentSquare[2][1]] &&
            grid[currentSquare[3][0]][currentSquare[3][1]] {
            total += 1
        }
        moveDirections(&currentSquare)
    }
    
    return total
}

func Day3() -> Int {
    readFile()
    
    var grid: [[Bool]] = []
    
    // Saving each number's frequency in the dictionary
    while let line = readLine() {
        var row: [Bool] = []
        for c in line {
            if c == "#" {
                row.append(true)
            } else {
                row.append(false)
            }
        }
        grid.append(row)
    }
    
    let n: Int = grid.count
    let m: Int = grid[0].count
    var total = 0
    
    for i in 0..<n {
        for j in 0..<m {
            if grid[i][j] == false {
                continue
            }
            total += checkSquares(&grid, i: i, j: j)
        }
    }
    
    return total
}

func isInGridBounds(_ i: Int, _ j: Int, _ n: Int, _ m: Int) -> Bool {
    return i >= 0 && i < n && j >= 0 && j < m
}

func addSquares(_ grid: inout [[Bool]], _ i: Int, _ j: Int, _ n: Int, _ m: Int) -> Int {
    var totalSquares: Int = 0
    var steps: Int = 1
    var isSquare = false
    
    while i + steps < n || j + steps < m {
        for k in i..<i+steps {
            var square: [Bool] = [
             grid[i][j+k],
             grid[i+k][j+steps],
             grid[i+steps][j+k],
             grid[i+k][j]
            ]
            
            // Check if all values in square are true
            for val in square {
                if !val {
                    isSquare = false
                    break
                }
                isSquare = true
            }
            
            if isSquare {
                totalSquares += 1
            }
        }
        steps += 1
    }
    return totalSquares
}

func Day3PartTwo() -> Int {
    readFile()
    
    var grid: [[Bool]] = []
    
    // Saving each number's frequency in the dictionary
    while let line = readLine() {
        var row: [Bool] = []
        for c in line {
            if c == "#" {
                row.append(true)
            } else {
                row.append(false)
            }
        }
        grid.append(row)
    }
    
    // [r][c]
    var n: Int = grid.count    // Amout of rows
    var m: Int = grid[0].count // Amount of columns
    
    // Amount of squares
    var total: Int = 0
    
    for i in 0..<n {
        for j in 0..<m {
            total += addSquares(&grid, i, j, n, m)
        }
    }
    
    
    return total
}

#Playground {
    // print(Day3PartTwo())
}
