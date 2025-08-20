//
//  TableTop.swift
//  ToyRobot
//
//  Created by Shaybaz Sayyed on 20/08/25.
//

import Foundation

struct TableTop {
  let width: Int
  let height: Int

  init(size: Int = 5) {
    self.width = size
    self.height = size
  }

  func contains(_ p: Position) -> Bool {
    p.x >= 0 && p.y >= 0 && p.x < width && p.y < height
  }
}
