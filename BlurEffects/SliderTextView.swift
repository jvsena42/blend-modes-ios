//
//  SliderTextView.swift
//  BlurEffects
//
//  Created by Joao Victor Sena Rocha on 30/08/25.
//
import SwiftUI

struct SliderTextView: View {
    @Binding var value: Double
    let minValue: Double
    let maxValue: Double
    let text: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("\(text.capitalized): \(value.formatted())")
                .fontWeight(.semibold)
                .font(.headline)
            
            Slider(value: $value, in: minValue...maxValue)
                .accentColor(color)
        }
    }
}

#Preview {
    SliderTextView(
        value:.constant(20),
        minValue: 0,
        maxValue: 100,
        text: "Blue effect",
        color: .blue
    )
}
