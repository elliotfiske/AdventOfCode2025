//
//  Day1Part1.swift
//  AdventOfCode2025
//
//  Created by Elliot Fiske on 12/19/25.
//

import Parsing
import SwiftUI

private func parseInput() throws -> [Int] {
  let str = try getString(fromFile: "Input1", fileExtension: "txt")
  let entry = Parse(input: Substring.self) {
    OneOf {
      Parse {
        "L"
        Int.parser()
      }
      Parse {
        "R"
        Int.parser()
      }.map(-)
    }
  }

  let entries = Many {
    entry
  } separator: {
    "\n"
  } terminator: {
    "\n"
  }

  return try entries.parse(str)
}

private func solve() throws -> String {
  let rotations = try parseInput()

  var zeroCount = 0
  var dial = 50

  for rotation in rotations {
    dial += rotation
    dial = dial % 100

    if dial == 0 {
      zeroCount += 1
    }
  }

  return String(zeroCount)
}

#Preview {
  XmasView(
    answer: {
      do {
        return .result(try solve())
      } catch {
        return .error("\(error)")
      }
    }())
}
