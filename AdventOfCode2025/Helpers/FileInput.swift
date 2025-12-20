//
//  FileInput.swift
//  AdventOfCode2025
//
//  Created by Elliot Fiske on 12/19/25.
//

import Foundation

enum FileError: Error, LocalizedError {
  case notFound
  case errorReading(String)

  var errorDescription: String? {
    switch self {
    case .notFound:
      return "File not found"
    case .errorReading(let details):
      return "Error reading file: \(details)"
    }
  }
}

func getString(fromFile name: String, fileExtension ext: String) throws -> String {
  // 1. Find the path to the file in the main bundle
  guard let filepath = Bundle.main.path(forResource: name, ofType: ext) else {
    throw FileError.notFound
  }

  do {
    // 2. Load the contents of the file into a String
    let contents = try String(contentsOfFile: filepath, encoding: .utf8)
    return contents
  } catch {
    // 3. Handle any errors (e.g., file could not be read, wrong encoding)
    throw FileError.errorReading("Error reading file \(filepath): \(error)")
  }
}
