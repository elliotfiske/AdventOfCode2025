//
//  Day2Part1.swift
//  AdventOfCode2025
//
//  Created by Elliot Fiske on 12/20/25.
//

import Parsing
import SwiftUI

private func getFromFile() throws -> String {
  return try getString(fromFile: "Input2", fileExtension: "txt")
}

private func parseInput(from string: String) throws -> [ClosedRange<Int>] {
  let range = Parse(input: Substring.self) {
    Int.parser()
    "-"
    Int.parser()
  }.map {
    ClosedRange(uncheckedBounds: ($0, $1))
  }

  let ranges = Many {
    range
  } separator: {
    ","
  } terminator: {
    "\n"
  }

  return try ranges.parse(string)
}

private func numDigits(_ num: Int) -> Int {
  Int(log10(Float(num)))
}

extension Decimal {
  var int: Int {
    return NSDecimalNumber(decimal: self).intValue
  }
}

// 2 -> 11
// 3 -> 1010
// 4 -> 1010
private func smallestRepeaterOfLength(_ length: Int) -> Int {
  let power = length / 2
  return pow(Decimal(10), power).int
}

private func sumInvalidIds(in range: ClosedRange<Int>) -> Int {
  // Find the smallest invalid id in the range
  var lowerHalf = smallestRepeaterOfLength(numDigits(range.lowerBound))

  var sum = 0

  while true {
    let invalidId = (lowerHalf + lowerHalf * pow(Decimal(10), numDigits(lowerHalf) + 1).int)

    if range.upperBound < invalidId {
      break
    }

    if range.lowerBound <= invalidId {
      sum += invalidId
      print("Invalid id: \(invalidId)")
    }

    lowerHalf += 1
  }

  return sum
}

private func solve(ranges: [ClosedRange<Int>]) -> String {
  var result = 0
  for range in ranges {
    print("Starting range \(range)")
    result += sumInvalidIds(in: range)
  }

  return String(result)
}

struct Day2Part1: View {
  @State var answer: Result = .result("Loading...")

  var body: some View {
    XmasView(
      answer: answer
    ).task {
      do {
        let fileStr = try getFromFile()
        let parsed = try parseInput(from: fileStr)
        //        answer = .result(try solve(ranges: [11...22]))
        answer = .result(solve(ranges: parsed))
      } catch {
        answer = .error("\(error)")
      }
    }
  }
}

#Preview("Answer") {
  Day2Part1()
}

#Preview("Tests") {
  XmasTestsView(
    tests: [
      // Input examples
      TestCase(
        "11-22",
        actual: sumInvalidIds(in: 11...22),
        expected: 33,
      ),
      TestCase(
        "95-115",
        actual: sumInvalidIds(in: 95...115),
        expected: 99,
      ),
      TestCase(
        "1188511880-1188511890",
        actual: sumInvalidIds(in: 11885_11880...11885_11890),
        expected: 11885_11885,
      ),
      // Full solve test
      TestCase(
        "Full example",
        actual: solve(ranges: [
          11...22, 95...115, 998...1012, 1_188_511_880...1_188_511_890, 222220...222224,
          1_698_522...1_698_528, 446443...446449, 38_593_856...38_593_862,
        ]),
        expected: "1227775554",
      ),
    ])
}

// 15173639427 is too high
