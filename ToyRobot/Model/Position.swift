//
//  Position.swift
//  ToyRobot
//
//  Created by Shaybaz Sayyed on 20/08/25.
//

import Foundation

struct Position: Equatable, Codable {
  var x: Int
  var y: Int

  func moved(towards direction: Direction) -> Position {
    let s = direction.step
    return .init(x: x + s.dx, y: y + s.dy)
  }
}
