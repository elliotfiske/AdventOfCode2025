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
        let dialWasZero = (dial == 0)

        dial += rotation

        while dial < 0 {
            if dialWasZero {
                zeroCount -= 1
            }

            dial += 100
            zeroCount += 1
        }

        while dial >= 100 {
            dial -= 100
            zeroCount += 1
        }
    }

    return String(zeroCount)
}

#Preview {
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

#Preview("Edge case 1") {
    XmasView(
        answer: {
            do {
                return .result(try solve([-50, -100]) + " should be 2")
            } catch {
                return .error("\(error)")
            }
        }()
    )
}

#Preview("Edge case 2") {
    XmasView(
        answer: {
            do {
                return .result(try solve([-50, 100]) + " should be 2")
            } catch {
                return .error("\(error)")
            }
        }()
    )
}

#Preview("Edge case 3") {
    XmasView(
        answer: {
            do {
                return .result(try solve([-50, -200]) + " should be 3")
            } catch {
                return .error("\(error)")
            }
        }()
    )
}

#Preview("Edge case twiddle") {
    XmasView(
        answer: {
            do {
                return .result(try solve([-50, 1, -1, 1, -1, 1]) + " should be 3")
            } catch {
                return .error("\(error)")
            }
        }()
    )
}

#Preview("Edge case example input") {
    XmasView(
        answer: {
            do {
                let parsed = try parseInput(
                    from: """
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
                )
                return .result(try solve(parsed) + " should be 6")
            } catch {
                return .error("\(error)")
            }
        }()
    )
}
