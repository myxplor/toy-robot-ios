//
//  RobotEngine.swift
//  ToyRobot
//
//  Created by Shaybaz Sayyed on 20/08/25.
//

import Foundation

struct Robot: Codable, Equatable {
  var position: Position
  var facing: Direction
}

final class RobotEngine {
  private let tabletop: TableTop
  private(set) var robot: Robot?

  init(tabletop: TableTop = TableTop()) {
    self.tabletop = tabletop
  }

  func reset() {
    robot = nil
  }

  @discardableResult
  func apply(_ command: Command) -> String? {
    switch command {

    case let .place(x, y, f):
      let p = Position(x: x, y: y)
      if tabletop.contains(p) { robot = Robot(position: p, facing: f) }
      return nil

    case .move:
      guard var r = robot else { return nil }
      let next = r.position.moved(towards: r.facing)
      if tabletop.contains(next) {
        r.position = next
        robot = r
      }
      return nil

    case .left:
      guard var r = robot else { return nil }
      r.facing = r.facing.left()
      robot = r
      return nil

    case .right:
      guard var r = robot else { return nil }
      r.facing = r.facing.right()
      robot = r
      return nil

    case .report:
      guard let r = robot else { return nil }
      return "\(r.position.x),\(r.position.y),\(r.facing.rawValue)"
    }
  }

  var stateString: String? {
    guard let r = robot else { return nil }
    return "\(r.position.x),\(r.position.y),\(r.facing.rawValue)"
  }
}
