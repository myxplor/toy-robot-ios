//
//  Direction.swift
//  ToyRobot
//
//  Created by Shaybaz Sayyed on 20/08/25.
//

import Foundation

enum Direction: String, CaseIterable, Codable {
  case north = "NORTH", east = "EAST", south = "SOUTH", west = "WEST"

  func left() -> Direction {
    switch self {
    case .north: return .west
    case .west:  return .south
    case .south: return .east
    case .east:  return .north
    }
  }

  func right() -> Direction {
    switch self {
    case .north: return .east
    case .east:  return .south
    case .south: return .west
    case .west:  return .north
    }
  }

  var step: (dx: Int, dy: Int) {
    switch self {
    case .north: return (0, 1)
    case .south: return (0, -1)
    case .east:  return (1, 0)
    case .west:  return (-1, 0)
    }
  }
}
