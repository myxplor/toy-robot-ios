//
//  ToyRobotTests.swift
//  ToyRobotTests
//
//  Created by Shaybaz Sayyed on 20/08/25.
//

import XCTest
@testable import ToyRobot

final class ToyRobotTests: XCTestCase {

  func run(_ lines: [String]) -> [String] {
    let engine = RobotEngine()
    var outputs: [String] = []
    for l in lines {
      if let cmd = CommandParser.parse(l),
         let out = engine.apply(cmd) { outputs.append(out) }
    }
    return outputs
  }

  func testExampleA() {
    let out = run(["PLACE 0,0,NORTH", "MOVE", "REPORT"])
    XCTAssertEqual(out, ["0,1,NORTH"])
  }

  func testExampleB() {
    let out = run(["PLACE 0,0,NORTH", "LEFT", "REPORT"])
    XCTAssertEqual(out, ["0,0,WEST"])
  }

  func testExampleC() {
    let out = run(["PLACE 1,2,EAST", "MOVE", "MOVE", "LEFT", "MOVE", "REPORT"])
    XCTAssertEqual(out, ["3,3,NORTH"])
  }

  func testIgnoresBeforeFirstPlace() {
    let out = run(["MOVE", "LEFT", "REPORT", "PLACE 2,2,SOUTH", "REPORT"])
    XCTAssertEqual(out, ["2,2,SOUTH"])
  }

  func testPreventFalling() {
    let out = run(["PLACE 4,4,NORTH", "MOVE", "RIGHT", "MOVE", "REPORT"])
    XCTAssertEqual(out, ["4,4,EAST"]) // moves ignored
  }
}
