//
//  SimulatorView.swift
//  ToyRobot
//
//  Created by Shaybaz Sayyed on 20/08/25.
//

import SwiftUI

struct SimulatorView: View {
  @StateObject private var vm = SimulatorViewModel()

  var body: some View {
    NavigationView {
      ScrollView {
        VStack(spacing: 16) {
          // Input
          VStack(alignment: .leading, spacing: 8) {
            Text("Commands")
              .font(.headline)
            TextEditor(text: $vm.input)
              .frame(minHeight: 160)
              .padding(8)
              .background(Color(.secondarySystemBackground))
              .cornerRadius(12)
              .font(.system(.body, design: .monospaced))
          }

          // Actions
          HStack {
            Button("Run") { vm.run() }
              .buttonStyle(.borderedProminent)
            Menu("Samples") {
              Button("Sample A") { vm.loadSample(0) }
              Button("Sample B") { vm.loadSample(1) }
              Button("Sample C") { vm.loadSample(2) }
            }
            Spacer()
            Text("Last state: \(vm.lastState)")
              .font(.subheadline)
              .foregroundColor(.secondary)
          }

          // Output
          VStack(alignment: .leading, spacing: 8) {
            Text("Output")
              .font(.headline)
            if vm.outputs.isEmpty {
              Text("—")
                .foregroundStyle(.secondary)
            } else {
              ForEach(Array(vm.outputs.enumerated()), id: \.offset) { _, line in
                HStack(alignment: .firstTextBaseline) {
                  Text("•")
                  Text(line).font(.system(.body, design: .monospaced))
                }
              }
            }
          }
        }
        .padding()
      }
      .navigationTitle("Toy Robot")
    }
  }
}
