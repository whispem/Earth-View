//
//  StarsView.swift
//  Earth View
//
//  Created by Emilie on 19/09/2025.
//
import SwiftUI

struct StarsView: View {
    let seed: Int
    let count: Int

    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            Canvas { context, size in
                var rng = SeededGenerator(seed: seed)
                for _ in 0..<count {
                    let x = Double.random(in: 0...Double(w), using: &rng)
                    let y = Double.random(in: 0...Double(h), using: &rng)
                    let r = Double.random(in: 0.3...1.8, using: &rng)
                    let opacity = Double.random(in: 0.2...0.95, using: &rng)
                    let rect = CGRect(x: x, y: y, width: r, height: r)
                    context.fill(Path(ellipseIn: rect), with: .color(Color.white.opacity(opacity)))
                }
            }
        }
    }
}


struct SeededGenerator: RandomNumberGenerator {
    private var state: UInt64

    init(seed: Int) {
        self.state = UInt64(seed)
        if self.state == 0 { self.state = 0xdeadbeef }
    }

    mutating func next() -> UInt64 {
        state &+= 0x9e3779b97f4a7c15
        var z = state
        z = (z ^ (z >> 30)) &* 0xbf58476d1ce4e5b9
        z = (z ^ (z >> 27)) &* 0x94d049bb133111eb
        return z ^ (z >> 31)
    }
}
