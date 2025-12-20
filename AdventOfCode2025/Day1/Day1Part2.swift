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
  var dialState = DialResult(position: 50, zeroHits: 0)

  for rotation in rotations {
    if rotation > 0 {
      dialState = rotateRight(dialState, by: rotation)
    } else {
      dialState = rotateLeft(dialState, by: -rotation)
    }
  }

  return String(dialState.zeroHits)
}

// MARK: - DialResult

struct DialResult: Equatable, CustomStringConvertible {
  let position: Int
  let zeroHits: Int

  var description: String {
    "(position: \(position), zeroHits: \(zeroHits))"
  }
}

private func rotateLeft(_ state: DialResult, by rotateBy: Int) -> DialResult {
  // If we can reach all the way around to 0, recurse.
  let distanceToZero =
    if state.position == 0 {
      100
    } else {
      state.position
    }

  if rotateBy >= distanceToZero {
    let rotationRemaining = rotateBy - distanceToZero
    let nextState = DialResult(position: 0, zeroHits: state.zeroHits + 1)
    return rotateLeft(nextState, by: rotationRemaining)
  }

  // Otherwise, rotate and return new position
  let newPosition = (state.position - rotateBy + 100) % 100
  return DialResult(position: newPosition, zeroHits: state.zeroHits)
}

private func rotateRight(_ state: DialResult, by rotateBy: Int) -> DialResult {
  // If we can reach 0, recurse.
  let distanceToZero = 100 - state.position
  if rotateBy >= distanceToZero {
    let rotationRemaining = (rotateBy - distanceToZero)
    let nextState = DialResult(position: 0, zeroHits: state.zeroHits + 1)
    return rotateRight(nextState, by: rotationRemaining)
  }

  // Otherwise rotate and return new position
  return DialResult(position: state.position + rotateBy, zeroHits: state.zeroHits)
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

let ZERO_DIAL = DialResult(position: 0, zeroHits: 0)
let ONE_DIAL = DialResult(position: 1, zeroHits: 0)

struct Part1Day1: View {
  var body: some View {
    XmasTestsView(
      tests: [
        // DialResult tests
        TestCase(
          "0 minus 50",
          actual: rotateLeft(ZERO_DIAL, by: 50),
          expected: DialResult(position: 50, zeroHits: 0)
        ),
        TestCase(
          "0 minus 100",
          actual: rotateLeft(ZERO_DIAL, by: 100),
          expected: DialResult(position: 0, zeroHits: 1)
        ),
        TestCase(
          "0 plus 100",
          actual: rotateRight(ZERO_DIAL, by: 100),
          expected: DialResult(position: 0, zeroHits: 1)
        ),
        TestCase(
          "0 plus 200",
          actual: rotateRight(ZERO_DIAL, by: 200),
          expected: DialResult(position: 0, zeroHits: 2)
        ),
        TestCase(
          "0 minus 200",
          actual: rotateLeft(ZERO_DIAL, by: 200),
          expected: DialResult(position: 0, zeroHits: 2)
        ),
        TestCase(
          "1 minus 100",
          actual: rotateLeft(ONE_DIAL, by: 100),
          expected: DialResult(position: 1, zeroHits: 1)
        ),
        TestCase(
          "1 plus 100",
          actual: rotateRight(ONE_DIAL, by: 100),
          expected: DialResult(position: 1, zeroHits: 1)
        ),
        TestCase(
          "1 plus 200",
          actual: rotateRight(ONE_DIAL, by: 200),
          expected: DialResult(position: 1, zeroHits: 2)
        ),
        TestCase(
          "1 minus 200",
          actual: rotateLeft(ONE_DIAL, by: 200),
          expected: DialResult(position: 1, zeroHits: 2)
        ),
        TestCase(
          "1 minus 101",
          actual: rotateLeft(ONE_DIAL, by: 101),
          expected: DialResult(position: 0, zeroHits: 2)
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
        TestCase(
          "Edge case 4: ",
          actual: runTest(input: [-50, 1, 99, -1, -99, 99]),
          expected: "3"
        ),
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
        TestCase(
          "Case 5: Big spins",
          actual: runTest(
            inputString: """
              L1000
              R1000

              """
          ),
          expected: "20"
        ),
      ]
    )
  }
}

#Preview("Tests") {
  Part1Day1()
}
