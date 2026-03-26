//
//  ContentView.swift
//  project-speed
//
//  Created by Holly Robins on 19/03/26.
//

import SwiftUI
import CoreMotion

struct ContentView: View {
    
    let motion = CMMotionManager()
    
    @State private var x: Double = 0
    @State private var y: Double = 0
    @State private var z: Double = 0
    
    var body: some View {
        VStack(spacing: 24) {
            Text("Accelerometer").font(.headline)
            Text("X: \(x, specifier: "%.3f") g")
            Text("Y: \(y, specifier: "%.3f") g")
            Text("Z: \(z, specifier: "%.3f") g")
        }
        .onAppear { start() }
    }
    
    func start() {
        motion.deviceMotionUpdateInterval = 0.01 // 100 times per second
        motion.startDeviceMotionUpdates(
            using: .xArbitraryZVertical,
            to: .main
        ) { data, error in
            guard let data = data else { return }
            x = data.userAcceleration.x
            y = data.userAcceleration.y
            z = data.userAcceleration.z
        }
    }
}
