//
//  Day1Part2.swift
//  AdventOfCode2025
//
//  Created by Elliot Fiske on 12/19/25.
//

import Parsing
import SwiftUI

private func getFromFile() throws -> String {
  return try getString(fromFile: "Input1", fileExtension: "txt")
}

private func parseInput(from string: String) throws -> [Int] {
  let entry = Parse(input: Substring.self) {
    OneOf {
      Parse {
        "L"
        Int.parser()
      }.map(-)
      Parse {
        "R"
        Int.parser()
      }
    }
  }

  let entries = Many {
    entry
  } separator: {
    "\n"
  } terminator: {
    "\n"
  }

  return try entries.parse(string)
}

private func solve(_ rotations: [Int]) throws -> String {
  var zeroCount = 0
  var dial = 50

  for rotation in rotations {
    let result = rotateDial(oldDial: dial, rotateBy: rotation)
    dial = result.newDial
    zeroCount += result.zeroHits
  }

  return String(zeroCount)
}

// MARK: - DialResult

struct DialResult: Equatable, CustomStringConvertible {
  let newDial: Int
  let zeroHits: Int

  var description: String {
    "(newDial: \(newDial), zeroHits: \(zeroHits))"
  }
}

private func rotateDial(oldDial: Int, rotateBy: Int) -> DialResult {
  var zeroHits = 0
  var newDial = oldDial + rotateBy

  if newDial < 0 {
    while newDial < 0 {
      newDial += 100
      zeroHits += 1
    }
  } else if newDial >= 100 {
    while newDial >= 100 {
      newDial -= 100
      zeroHits += 1
    }
  } else {
    if newDial == 0 { zeroHits += 1 }
  }

  if oldDial == 0 && rotateBy < 0 && rotateBy > -100 {
    zeroHits -= 1
  }

  return DialResult(newDial: newDial, zeroHits: zeroHits)
}

// MARK: - Previews

#Preview("Answer") {
  XmasView(
    answer: {
      do {
        let fileStr = try getFromFile()
        let parsed = try parseInput(from: fileStr)
        return .result(try solve(parsed))
      } catch {
        return .error("\(error)")
      }
    }()
  )
}

private func runTest(input: [Int]) -> Result {
  do {
    return .result(try solve(input))
  } catch {
    return .error("\(error)")
  }
}

private func runTest(inputString: String) -> Result {
  do {
    let parsed = try parseInput(from: inputString)
    return .result(try solve(parsed))
  } catch {
    return .error("\(error)")
  }
}

#Preview("Tests") {
  XmasTestsView(
    tests: [
      // DialResult tests
      TestCase(
        "0 minus 50",
        actual: rotateDial(oldDial: 0, rotateBy: -50),
        expected: DialResult(newDial: 50, zeroHits: 0)
      ),
      TestCase(
        "0 minus 100",
        actual: rotateDial(oldDial: 0, rotateBy: -100),
        expected: DialResult(newDial: 0, zeroHits: 1)
      ),
      TestCase(
        "0 plus 100",
        actual: rotateDial(oldDial: 0, rotateBy: 100),
        expected: DialResult(newDial: 0, zeroHits: 1)
      ),
      TestCase(
        "0 plus 200",
        actual: rotateDial(oldDial: 0, rotateBy: 200),
        expected: DialResult(newDial: 0, zeroHits: 2)
      ),
      TestCase(
        "0 minus 200",
        actual: rotateDial(oldDial: 0, rotateBy: -200),
        expected: DialResult(newDial: 0, zeroHits: 2)
      ),
      TestCase(
        "1 minus 100",
        actual: rotateDial(oldDial: 1, rotateBy: -100),
        expected: DialResult(newDial: 1, zeroHits: 1)
      ),
      TestCase(
        "1 plus 100",
        actual: rotateDial(oldDial: 1, rotateBy: 100),
        expected: DialResult(newDial: 1, zeroHits: 1)
      ),
      TestCase(
        "1 plus 200",
        actual: rotateDial(oldDial: 1, rotateBy: 200),
        expected: DialResult(newDial: 1, zeroHits: 2)
      ),
      TestCase(
        "1 minus 200",
        actual: rotateDial(oldDial: 1, rotateBy: -200),
        expected: DialResult(newDial: 1, zeroHits: 2)
      ),

      // Full solve tests
      TestCase(
        "Edge case 1: -50, -100",
        actual: runTest(input: [-50, -100]),
        expected: "2"
      ),
      TestCase(
        "Edge case 2: -50, 100",
        actual: runTest(input: [-50, 100]),
        expected: "2"
      ),
      TestCase(
        "Edge case 3: -50, -200",
        actual: runTest(input: [-50, -200]),
        expected: "3"
      ),
      TestCase("Edge case 4: ", actual: runTest(input: [-50, 1, 99, -1, -99, 99]), expected: "3"),
      TestCase(
        "Edge case twiddle",
        actual: runTest(input: [-50, 1, -1, 1, -1, 1]),
        expected: "3"
      ),
      TestCase(
        "Edge case twiddle 2",
        actual: runTest(input: [-50, 1, -1, -1, 1, 1]),
        expected: "3"
      ),
      TestCase(
        "Example input",
        actual: runTest(
          inputString: """
            L68
            L30
            R48
            L5
            R60
            L55
            L1
            L99
            R14
            L82

            """
        ),
        expected: "6"
      ),
      TestCase(
        "Edge case 1 (string): L50, L100",
        actual: runTest(
          inputString: """
            L50
            L100

            """
        ),
        expected: "2"
      ),
      TestCase(
        "Edge case 2 (string): L50, R100",
        actual: runTest(
          inputString: """
            L50
            R100

            """
        ),
        expected: "2"
      ),
      TestCase(
        "Edge case 3 (string): L50, L200",
        actual: runTest(
          inputString: """
            L50
            L200

            """
        ),
        expected: "3"
      ),
      TestCase(
        "Edge case 4 (string): L50, R1, R99, L1, L99, R99",
        actual: runTest(
          inputString: """
            L50
            R1
            R99
            L1
            L99
            R99

            """
        ),
        expected: "3"
      ),
    ]
  )
}
