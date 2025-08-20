//
//  Command.swift
//  ToyRobot
//
//  Created by Shaybaz Sayyed on 20/08/25.
//

import Foundation

enum Command: Equatable {
  case place(x: Int, y: Int, f: Direction)
  case move
  case left
  case right
  case report
}
