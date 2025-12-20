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
