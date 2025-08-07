//
//  SiriAnimation.swift

import SwiftUI

struct SiriAnimation: View {
    @State var isRotating = false
    @State var level = 0.0
    
    let threshold: Double = 0.3
    
    var body: some View {
        ZStack {
            ZStack {
                Image(.shadow)
                Image(.iconBg)
                    .scaleEffect(0.5)
                
                Image(.blueRight)
                    .rotationEffect(.degrees(isRotating ? -359 : 420))
                    .hueRotation(.degrees(isRotating ? 720 : -50))
                    .rotation3DEffect(.degrees(75), axis: (x: 1, y: 0, z: isRotating ? -5 : 15))
                    .scaleEffect(level < threshold ? threshold : level)
                    .blendMode(.colorBurn)
                
                Image(.blueMiddle)
                    .rotationEffect(.degrees(isRotating ? -359 : 420))
                    .hueRotation(.degrees(isRotating ? -150 : 0))
                    .rotation3DEffect(.degrees(75), axis: (x: isRotating ? 1 : 5, y: 0, z: 0))
                    .blur(radius: 25)
                    .scaleEffect(level < threshold ? threshold : level)
                
                Image(.pinkTop)
                    .rotationEffect(.degrees(isRotating ? 320 : -359))
                    .hueRotation(.degrees(isRotating ? -270 : 60))
                
                Image(.pinkLeft)
                    .rotationEffect(.degrees(isRotating ? -359 : 179))
                    .hueRotation(.degrees(isRotating ? -220 : 300))
                    .scaleEffect(level < threshold ? threshold : level)
                
                Image(.intersect)
                    .rotationEffect(.degrees(isRotating ? 30 : -420))
                    .hueRotation(.degrees(isRotating ? 0 : 720))
                    .rotation3DEffect(.degrees(-360), axis: (x: 1, y: 5, z: 1))
                    .scaleEffect(level < threshold ? threshold : level)
                
                // Here
                Image(.greenRight)
                    .rotationEffect(.degrees(isRotating ? -300 : 359))
                    .hueRotation(.degrees(isRotating ? 300 : -15))
                    .rotation3DEffect(.degrees(-15), axis: (x: 1, y: isRotating ? -1 : 1, z: 0))
                    .scaleEffect(level < threshold ? threshold : level)
                    .blur(radius: 25)
                    .opacity(0.5)
                    .blendMode(.colorBurn)
                
                Image(.greenLeft)
                    .rotationEffect(.degrees(isRotating ? 359 : -358))
                    .hueRotation(.degrees(isRotating ? 180 :50))
                    .rotation3DEffect(.degrees(330), axis: (x: 1, y:isRotating ? -5 : 15, z: 0))
                    .scaleEffect(level < threshold ? threshold : level)
                    .blur(radius: 25)
                
                Image(.bottomPink)
                    .rotationEffect(.degrees(isRotating ? 400 : -359))
                    .hueRotation(.degrees(isRotating ? 0 : 230))
                    .opacity(0.25)
                    .blendMode(.multiply)
                    .rotation3DEffect(.degrees(75), axis: (x: 5, y:isRotating ? 1 : -45, z: 0))
            }
            .blendMode(isRotating ? .hardLight : .difference )
            
            Image(.highlight)
                .rotationEffect(.degrees(isRotating ? 359 : 250))
                .hueRotation(.degrees(isRotating ? 0 : 230))
                .padding()
                .onAppear{
                    withAnimation(.easeInOut(duration: 12).repeatForever(autoreverses: false)) {
                        isRotating.toggle()
                    }
                }
                .onAppear {
                    Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { _ in
                        withAnimation(.easeInOut) {
                            level = Double.random(in: 0.0...1.0)
                        }
                    }
                }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    SiriAnimation()
}
