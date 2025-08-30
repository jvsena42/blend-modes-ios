//
//  ContentView.swift
//  BlurEffects
//
//  Created by Joao Victor Sena Rocha on 30/08/25.
//

import SwiftUI

struct BlurEffects: View {
    @State private var mainBlurRadius: Double = 10.0
    @State private var redBlurRadius: Double = 10.0
    @State private var blueBlurRadius: Double = 10.0
    
    let blendModes: [BlendMode] = [.plusLighter, .softLight, .normal]
    
    @State private var blendModeIndex: Int = 0
    
    var blendMode: BlendMode {
        blendModes[blendModeIndex]
    }
    
    var body: some View {
        VStack {
            ZStack {
                LinearGradient(
                    colors: [
                        .blue,
                        .red,
                        .green,
                        .purple
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .blur(radius: mainBlurRadius)
                
                Rectangle()
                    .fill(.ultraThinMaterial)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .overlay{
                        Text("Blur effects")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .padding()
                    }
                    .padding()
                
                BlendedCircleView(
                    color: .red,
                    circleRadius: 200,
                    offsetX: -100,
                    offsetY: 100,
                    blurRadius: redBlurRadius,
                    blendMode: blendMode
                )
                
                BlendedCircleView(
                    color: .blue,
                    circleRadius: 150,
                    offsetX: 120,
                    offsetY: -80,
                    blurRadius: blueBlurRadius,
                    blendMode: blendMode
                )
            }
            .onTapGesture {
                blendModeIndex = (blendModeIndex + 1) % blendModes.count
            }
            
            VStack(spacing: 20) {
                SliderTextView(
                    value:$mainBlurRadius,
                    minValue: 0,
                    maxValue: 100,
                    text: "Main Blur radius",
                    color: .purple
                )
               
                SliderTextView(
                        value:$redBlurRadius,
                        minValue: 0,
                        maxValue: 100,
                        text: "Red Blur radius",
                        color: .red
                )
            
                SliderTextView(
                    value:$blueBlurRadius,
                    minValue: 0,
                    maxValue: 100,
                    text: "Blue Blur radius",
                    color: .blue
                )
                
            }
            .padding()
            
        }
    }
}

#Preview {
    BlurEffects()
}
