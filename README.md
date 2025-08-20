# ToyRobot
This project is an implementation of the classic Toy Robot Simulator coding challenge.
It’s built in Swift, using SwiftUI with an MVVM architecture to keep things clean and testable.
The simulator lets you control a robot on a 5×5 grid using simple text commands.
Invalid moves are ignored, and the robot won’t fall off the table.

Features
Supports the commands:
PLACE X,Y,F → put the robot on the table
MOVE → move one step forward
LEFT / RIGHT → rotate 90°
REPORT → output the current position and direction
Prevents falling off the grid
Ignores commands until the first valid PLACE
Includes unit tests for all sample scenarios

Tech
Swift 5.9+
SwiftUI
MVVM
Xcode 15+, iOS 16+

ToyRobot/
 ├─ Models/        # Core types like Direction, Position, Command
 ├─ Services/      # RobotEngine, CommandParser
 ├─ ViewModels/    # SimulatorViewModel
 ├─ Views/         # SwiftUI SimulatorView
 ├─ ToyRobotApp.swift
ToyRobotTests/     # XCTest unit tests


How to Run
Open the project in Xcode.
Choose an iPhone simulator.
Run the app.
Type commands in the editor and tap Run.
