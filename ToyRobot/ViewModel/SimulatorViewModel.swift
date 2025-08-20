//
//  SimulatorViewModel.swift
//  ToyRobot
//
//  Created by Shaybaz Sayyed on 20/08/25.
//

import Foundation
import Combine

final class SimulatorViewModel: ObservableObject {
  @Published var input: String = ""
  @Published private(set) var outputs: [String] = []
  @Published private(set) var lastState: String = "—"

  private let engine = RobotEngine()

  func run() {
    outputs.removeAll()
    engine.reset()

    input
      .split(whereSeparator: \.isNewline)
      .map(String.init)
      .forEach { line in
        guard let cmd = CommandParser.parse(line) else { return }
        if let out = engine.apply(cmd) {
          outputs.append(out)
        }
      }

    lastState = engine.stateString ?? "—"
  }

  func loadSample(_ idx: Int) {
    switch idx {
    case 0:
      input = """
      PLACE 0,0,NORTH
      MOVE
      REPORT
      """
    case 1:
      input = """
      PLACE 0,0,NORTH
      LEFT
      REPORT
      """
    default:
      input = """
      PLACE 1,2,EAST
      MOVE
      MOVE
      LEFT
      MOVE
      REPORT
      """
    }
  }
}
