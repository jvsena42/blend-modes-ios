//
//  BlendedCircleView.swift
//  BlurEffects
//
//  Created by Joao Victor Sena Rocha on 30/08/25.
//

import SwiftUI

struct BlendedCircleView: View {
    let color: Color
    let circleRadius: Double
    let offsetX: Double
    let offsetY: Double
    let blurRadius: Double
    let blendMode: BlendMode
    
    
    var body: some View {
        Circle()
            .fill(color)
            .frame(width: circleRadius, height: circleRadius)
            .offset(
                x: offsetX,
                y: offsetY
            )
            .blur(radius: blurRadius)
            .blendMode(blendMode)
    }
}

#Preview {
    BlendedCircleView(
        color: .red,
        circleRadius: 100,
        offsetX: 0,
        offsetY: 0,
        blurRadius: 10,
        blendMode: .normal
    )
}
