//
//  PrettyView.swift
//  AdventOfCode2025
//
//  Created by Elliot Fiske on 12/19/25.
//

import AppKit
import Foundation
import SwiftUI

enum Result {
  case error(String)
  case result(String)
}

struct XmasView: View {
  let answer: Result
  @State private var justCopied = false

  private var isError: Bool {
    if case .error = answer { return true }
    return false
  }

  private func copyToClipboard(_ text: String) {
    let pasteboard = NSPasteboard.general
    pasteboard.clearContents()
    pasteboard.setString(text, forType: .string)

    withAnimation(.easeInOut(duration: 0.2)) {
      justCopied = true
    }

    DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
      withAnimation(.easeInOut(duration: 0.2)) {
        justCopied = false
      }
    }
  }

  var body: some View {
    ZStack {
      // Background changes based on state
      LinearGradient(
        colors: isError
          ? [
            Color(red: 0.2, green: 0.1, blue: 0.1),
            Color(red: 0.1, green: 0.05, blue: 0.05),
          ]
          : [
            Color(red: 0.1, green: 0.15, blue: 0.2),
            Color(red: 0.05, green: 0.1, blue: 0.15),
          ],
        startPoint: .top,
        endPoint: .bottom
      )
      .ignoresSafeArea()

      // Scattered snowflakes (or coal pieces for errors!)
      GeometryReader { geo in
        ForEach(0..<snowflakes.count, id: \.self) { i in
          let flake = snowflakes[i]
          Text(isError ? "ite" : "❄️")
            .font(.system(size: flake.size))
            .opacity(flake.opacity)
            .position(
              x: flake.x * geo.size.width,
              y: flake.y * geo.size.height
            )
        }
      }

      VStack(spacing: 24) {
        // Header changes based on state
        HStack(spacing: 8) {
          Text(isError ? "🥀" : "🎄")
            .font(.system(size: 32))
          Text("Day 1")
            .font(
              .system(size: 28, weight: .bold, design: .rounded)
            )
            .foregroundStyle(
              LinearGradient(
                colors: isError
                  ? [
                    Color(red: 0.6, green: 0.4, blue: 0.4),
                    Color(red: 0.5, green: 0.3, blue: 0.3),
                  ]
                  : [
                    Color(red: 0.9, green: 0.8, blue: 0.5),
                    Color(red: 0.85, green: 0.65, blue: 0.4),
                  ],
                startPoint: .top,
                endPoint: .bottom
              )
            )
          Text(isError ? "🥀" : "🎄")
            .font(.system(size: 32))
        }

        // Answer/Error card
        VStack(spacing: 16) {
          switch answer {
          case .result(let value):
            Text("⭐ Answer ⭐")
              .font(
                .system(
                  size: 14,
                  weight: .semibold,
                  design: .rounded
                )
              )
              .foregroundColor(
                Color(red: 0.7, green: 0.6, blue: 0.4)
              )
              .tracking(2)

            Text(value)
              .font(
                .system(
                  size: 48,
                  weight: .bold,
                  design: .monospaced
                )
              )
              .foregroundStyle(
                LinearGradient(
                  colors: [
                    .white,
                    Color(red: 0.85, green: 0.9, blue: 1.0),
                  ],
                  startPoint: .top,
                  endPoint: .bottom
                )
              )
              .shadow(
                color: Color(red: 0.4, green: 0.7, blue: 1.0)
                  .opacity(0.5),
                radius: 10
              )

            Button {
              copyToClipboard(value)
            } label: {
              HStack(spacing: 6) {
                Image(systemName: justCopied ? "checkmark" : "doc.on.doc")
                  .font(.system(size: 12, weight: .semibold))
                Text(justCopied ? "Copied!" : "Copy Answer")
                  .font(.system(size: 12, weight: .semibold, design: .rounded))
              }
              .foregroundColor(
                justCopied
                  ? Color(red: 0.4, green: 0.8, blue: 0.5)
                  : Color(red: 0.9, green: 0.85, blue: 0.7)
              )
              .padding(.horizontal, 16)
              .padding(.vertical, 8)
              .background(
                Capsule()
                  .fill(
                    justCopied
                      ? Color(red: 0.2, green: 0.4, blue: 0.25)
                      : Color(red: 0.3, green: 0.12, blue: 0.12)
                  )
              )
              .overlay(
                Capsule()
                  .stroke(
                    justCopied
                      ? Color(red: 0.4, green: 0.7, blue: 0.45).opacity(0.5)
                      : Color(red: 0.9, green: 0.8, blue: 0.5).opacity(0.3),
                    lineWidth: 1
                  )
              )
            }
            .buttonStyle(.plain)
            .padding(.top, 8)

          case .error(let message):
            Text("🧝‍♂️💦")
              .font(.system(size: 40))

            Text("Oh no! The elves dropped\nyour code in the eggnog!")
              .font(
                .system(
                  size: 14,
                  weight: .medium,
                  design: .rounded
                )
              )
              .foregroundColor(
                Color(red: 0.9, green: 0.7, blue: 0.7)
              )
              .multilineTextAlignment(.center)

            Text(message)
              .font(
                .system(
                  size: 12,
                  weight: .regular,
                  design: .monospaced
                )
              )
              .foregroundColor(
                Color(red: 0.8, green: 0.5, blue: 0.5)
              )
              .lineLimit(3)
              .padding(.horizontal, 8)

            Text("🪨 You got coal! 🪨")
              .font(
                .system(
                  size: 11,
                  weight: .bold,
                  design: .rounded
                )
              )
              .foregroundColor(
                Color(red: 0.5, green: 0.4, blue: 0.4)
              )
              .tracking(1)
          }
        }
        .padding(.horizontal, 48)
        .padding(.vertical, 32)
        .background(
          RoundedRectangle(cornerRadius: 20)
            .fill(
              LinearGradient(
                colors: isError
                  ? [
                    Color(red: 0.25, green: 0.15, blue: 0.15),
                    Color(red: 0.15, green: 0.08, blue: 0.08),
                  ]
                  : [
                    Color(red: 0.6, green: 0.15, blue: 0.15),
                    Color(red: 0.4, green: 0.1, blue: 0.1),
                  ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
              )
            )
            .shadow(color: .black.opacity(0.4), radius: 20, y: 10)
        )
        .overlay(
          RoundedRectangle(cornerRadius: 20)
            .stroke(
              LinearGradient(
                colors: isError
                  ? [
                    Color(red: 0.5, green: 0.3, blue: 0.3)
                      .opacity(0.6),
                    Color(red: 0.4, green: 0.2, blue: 0.2)
                      .opacity(0.2),
                  ]
                  : [
                    Color(red: 0.9, green: 0.8, blue: 0.5)
                      .opacity(0.6),
                    Color(red: 0.9, green: 0.8, blue: 0.5)
                      .opacity(0.2),
                  ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
              ),
              lineWidth: 2
            )
        )

        // Decorative elements change based on state
        HStack(spacing: 16) {
          if isError {
            Text("💔")
            Text("🪨")
            Text("😢")
            Text("🪨")
            Text("💔")
          } else {
            Text("🔴")
            Text("🟢")
            Text("🔴")
            Text("🟢")
            Text("🔴")
          }
        }
        .font(.system(size: 16))
        .opacity(0.8)
      }
    }
  }
}

// MARK: - Test Cases View

struct TestCase: Identifiable {
  let id = UUID()
  let name: String
  let expected: String
  let actual: Result

  var isPassing: Bool {
    if case .result(let value) = actual {
      return value == expected
    }
    return false
  }
}

extension TestCase {
  /// Quick test case from a boolean condition
  init(_ name: String, passes: Bool) {
    self.init(
      name: name,
      expected: "true",
      actual: passes ? .result("true") : .result("false")
    )
  }

  /// Test case comparing actual vs expected values (Equatable + CustomStringConvertible)
  init<T: Equatable & CustomStringConvertible>(
    _ name: String,
    actual: T,
    expected: T
  ) {
    self.init(
      name: name,
      expected: String(describing: expected),
      actual: .result(String(describing: actual))
    )
  }

  /// Test case comparing actual vs expected integers
  init(_ name: String, actual: Int, expected: Int) {
    self.init(
      name: name,
      expected: String(expected),
      actual: .result(String(actual))
    )
  }

  /// Test case comparing actual vs expected strings
  init(_ name: String, actual: String, expected: String) {
    self.init(
      name: name,
      expected: expected,
      actual: .result(actual)
    )
  }

  /// Test case with Result (for functions that might throw)
  init(_ name: String, actual: Result, expected: String) {
    self.init(
      name: name,
      expected: expected,
      actual: actual
    )
  }
}

struct XmasTestsView: View {
  let tests: [TestCase]

  private var passingCount: Int {
    tests.filter { $0.isPassing }.count
  }

  private var allPassing: Bool {
    passingCount == tests.count
  }

  var body: some View {
    ZStack {
      // Background
      LinearGradient(
        colors: [
          Color(red: 0.1, green: 0.15, blue: 0.2),
          Color(red: 0.05, green: 0.1, blue: 0.15),
        ],
        startPoint: .top,
        endPoint: .bottom
      )
      .ignoresSafeArea()

      // Snowflakes
      GeometryReader { geo in
        ForEach(0..<snowflakes.count, id: \.self) { i in
          let flake = snowflakes[i]
          Text("❄️")
            .font(.system(size: flake.size))
            .opacity(flake.opacity)
            .position(
              x: flake.x * geo.size.width,
              y: flake.y * geo.size.height
            )
        }
      }

      VStack(spacing: 12) {
        // Header with integrated summary
        HStack(spacing: 12) {
          Text("🧪")
            .font(.system(size: 20))
          Text("Test Cases")
            .font(.system(size: 18, weight: .bold, design: .rounded))
            .foregroundStyle(
              LinearGradient(
                colors: [
                  Color(red: 0.9, green: 0.8, blue: 0.5),
                  Color(red: 0.85, green: 0.65, blue: 0.4),
                ],
                startPoint: .top,
                endPoint: .bottom
              )
            )

          // Summary badge inline
          HStack(spacing: 4) {
            Text(allPassing ? "🎁" : "📦")
              .font(.system(size: 12))
            Text("\(passingCount)/\(tests.count)")
              .font(.system(size: 12, weight: .semibold, design: .rounded))
          }
          .foregroundColor(
            allPassing
              ? Color(red: 0.5, green: 0.9, blue: 0.6)
              : Color(red: 0.9, green: 0.8, blue: 0.5)
          )
          .padding(.horizontal, 10)
          .padding(.vertical, 4)
          .background(
            Capsule()
              .fill(
                allPassing
                  ? Color(red: 0.15, green: 0.3, blue: 0.18)
                  : Color(red: 0.25, green: 0.2, blue: 0.1)
              )
          )
        }

        // Test cases list in 2 columns
        ScrollView {
          Grid(horizontalSpacing: 8, verticalSpacing: 8) {
            ForEach(Array(stride(from: 0, to: tests.count, by: 2)), id: \.self) { rowIndex in
              GridRow {
                TestCaseRow(test: tests[rowIndex])
                if rowIndex + 1 < tests.count {
                  TestCaseRow(test: tests[rowIndex + 1])
                } else {
                  Color.clear
                }
              }
            }
          }
          .padding(.horizontal, 16)
        }

        // Footer ornaments
        HStack(spacing: 16) {
          Text("🔴")
          Text("🟢")
          Text("🔴")
          Text("🟢")
          Text("🔴")
        }
        .font(.system(size: 14))
        .opacity(0.8)
      }
      .padding(.vertical, 16)
    }
    .frame(minWidth: 600, minHeight: 500)
  }
}

struct TestCaseRow: View {
  let test: TestCase

  private var statusIcon: String {
    if case .error = test.actual {
      return "💥"
    }
    return test.isPassing ? "✅" : "❌"
  }

  private var statusColor: Color {
    if case .error = test.actual {
      return Color(red: 0.9, green: 0.5, blue: 0.3)
    }
    return test.isPassing
      ? Color(red: 0.4, green: 0.8, blue: 0.5)
      : Color(red: 0.9, green: 0.4, blue: 0.4)
  }

  var body: some View {
    VStack(alignment: .leading, spacing: 4) {
      // Header: icon + name
      HStack(spacing: 6) {
        Text(statusIcon)
          .font(.system(size: 12))
        Text(test.name)
          .font(.system(size: 11, weight: .semibold, design: .rounded))
          .foregroundColor(.white)
          .lineLimit(1)
      }

      // Result details
      switch test.actual {
      case .result(let value):
        if test.isPassing {
          HStack(spacing: 4) {
            Text("=")
              .foregroundColor(Color(red: 0.5, green: 0.7, blue: 0.55))
            Text(value)
              .foregroundColor(Color(red: 0.6, green: 0.85, blue: 0.65))
          }
          .font(.system(size: 10, weight: .medium, design: .monospaced))
        } else {
          VStack(alignment: .leading, spacing: 2) {
            HStack(spacing: 4) {
              Text("got")
                .foregroundColor(Color(red: 0.7, green: 0.45, blue: 0.45))
              Text(value)
                .foregroundColor(Color(red: 0.95, green: 0.5, blue: 0.5))
            }
            HStack(spacing: 4) {
              Text("expected")
                .foregroundColor(Color(red: 0.5, green: 0.5, blue: 0.45))
              Text(test.expected)
                .foregroundColor(Color(red: 0.7, green: 0.7, blue: 0.6))
            }
          }
          .font(.system(size: 10, weight: .medium, design: .monospaced))
        }
      case .error(let message):
        Text(message)
          .font(.system(size: 9, weight: .regular, design: .monospaced))
          .foregroundColor(Color(red: 0.9, green: 0.6, blue: 0.4))
          .lineLimit(2)
      }

      Spacer(minLength: 0)
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    .padding(.horizontal, 10)
    .padding(.vertical, 8)
    .background(
      RoundedRectangle(cornerRadius: 8)
        .fill(Color(red: 0.12, green: 0.14, blue: 0.18))
    )
    .overlay(
      RoundedRectangle(cornerRadius: 8)
        .stroke(statusColor.opacity(0.3), lineWidth: 1)
    )
  }
}

// MARK: - Snowflake Data

// Predetermined snowflake positions (x%, y%, size, opacity)
private let snowflakes: [(x: CGFloat, y: CGFloat, size: CGFloat, opacity: Double)] = [
  (0.05, 0.08, 12, 0.5),
  (0.15, 0.25, 16, 0.4),
  (0.08, 0.55, 10, 0.6),
  (0.12, 0.78, 18, 0.35),
  (0.22, 0.12, 14, 0.55),
  (0.28, 0.45, 9, 0.7),
  (0.35, 0.88, 15, 0.4),
  (0.42, 0.05, 11, 0.5),
  (0.55, 0.15, 17, 0.45),
  (0.48, 0.92, 13, 0.6),
  (0.62, 0.35, 10, 0.55),
  (0.68, 0.72, 19, 0.35),
  (0.75, 0.08, 12, 0.65),
  (0.72, 0.58, 8, 0.5),
  (0.82, 0.28, 16, 0.4),
  (0.88, 0.85, 14, 0.55),
  (0.92, 0.45, 11, 0.7),
  (0.95, 0.12, 20, 0.3),
  (0.78, 0.95, 9, 0.6),
  (0.38, 0.62, 13, 0.45),
]

#Preview("Success") {
  XmasView(answer: .result("42"))
}

#Preview("Error") {
  XmasView(answer: .error("unexpectedInput: Line 47 contains a rogue reindeer 🦌"))
}

#Preview("Tests - All Passing") {
  XmasTestsView(tests: [
    TestCase(name: "Simple case", expected: "2", actual: .result("2")),
    TestCase(name: "Edge case", expected: "5", actual: .result("5")),
    TestCase(name: "Large input", expected: "42", actual: .result("42")),
  ])
}

#Preview("Tests - Mixed") {
  XmasTestsView(tests: [
    TestCase(name: "Simple case", expected: "2", actual: .result("2")),
    TestCase(name: "Failing test", expected: "5", actual: .result("3")),
    TestCase(name: "Error case", expected: "10", actual: .error("Parser exploded 💥")),
    TestCase(name: "Another passing", expected: "7", actual: .result("7")),
  ])
}
