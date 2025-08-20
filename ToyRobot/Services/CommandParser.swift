//
//  CommandParser.swift
//  ToyRobot
//
//  Created by Shaybaz Sayyed on 20/08/25.
//

import Foundation

struct CommandParser {
  static func parse(_ line: String) -> Command? {
    let trimmed = line.trimmingCharacters(in: .whitespacesAndNewlines)
    guard !trimmed.isEmpty else { return nil }

    let upper = trimmed.uppercased()

    if upper == "MOVE" { return .move }
    if upper == "LEFT" { return .left }
    if upper == "RIGHT" { return .right }
    if upper == "REPORT" { return .report }

    if upper.hasPrefix("PLACE ") {
      let argString = upper.dropFirst("PLACE ".count)
      let parts = argString.split(separator: ",").map { $0.trimmingCharacters(in: .whitespaces) }
      guard parts.count == 3,
            let x = Int(parts[0]),
            let y = Int(parts[1]),
            let dir = Direction(rawValue: parts[2]) else { return nil }
      return .place(x: x, y: y, f: dir)
    }

    return nil
  }
}
