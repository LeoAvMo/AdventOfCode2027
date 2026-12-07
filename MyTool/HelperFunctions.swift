//
//  HelperFunctions.swift
//  MyTool
//
//  Created by Leo A.Molina on 06/12/26.
//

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
