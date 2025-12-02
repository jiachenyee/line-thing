//
//  ContentView.swift
//  line thing
//
//  Created by Jia Chen Yee on 2/12/25.
//

import SwiftUI

struct ContentView: View {
    @State private var x1 = ""
    @State private var y1 = ""
    @State private var x2 = ""
    @State private var y2 = ""
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Point 1") {
                    TextField("x1", text: $x1)
                    TextField("y1", text: $y1)
                }
                
                Section("Point 2") {
                    TextField("x2", text: $x2)
                    TextField("y2", text: $y2)
                }
                
                if let result = calculateLine() {
                    Section("Result") {
                        Text(result)
                            .font(.headline)
                        Button("Reset") {
                            x1 = ""
                            y1 = ""
                            x2 = ""
                            y2 = ""
                        }
                    }
                }
            }
            .navigationTitle("line thing")
        }
    }
    
    func calculateLine() -> String? {
        guard let x1 = Double(x1),
              let y1 = Double(y1),
              let x2 = Double(x2),
              let y2 = Double(y2) else {
            return nil
        }
        
        if x1 == x2 {
            return "Vertical line:  x = \(x1)"
        }
        
        let m = (y2 - y1) / (x2 - x1)
        let b = y1 - m * x1
        
        let mStr = formatNumber(m)
        let bStr = formatNumber(b, withSign: true)
        
        return "y = \(mStr)x\(bStr)"
    }
    
    func formatNumber(_ value: Double, withSign sign: Bool = false) -> String {
        let formatter = NumberFormatter()
        formatter.maximumFractionDigits = 3
        formatter.minimumFractionDigits = 0
        formatter.minimumIntegerDigits = 1
        
        var string = formatter.string(for: value) ?? "\(value)"
        
        if sign && value >= 0 {
            string = "+ " + string
        }
        
        return string
    }
}

#Preview {
    ContentView()
}
