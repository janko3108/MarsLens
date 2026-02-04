//  Created by Janko Leskovac & Kristijan Nincevic

import SwiftUI

struct LaunchScreen: View {

    @State private var ufoOffsetX: CGFloat = -250
    @State private var ufoOffsetY: CGFloat = 0
    @State private var ufoScale: CGFloat = 1.0
    @State private var ufoOpacity: CGFloat = 1.0
    @State private var dimensionShift = false
    @State private var starBlink = false

    
    @State private var titleOpacity: CGFloat = 0.0
    @State private var titleScale: CGFloat = 0.8

    var body: some View {
        ZStack {
     
            LinearGradient(
                colors: [Color.black, Theme.deepSpace],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

         
            Image("ufo")
                .resizable()
                .scaledToFit()
                .frame(width: 170, height: 170)
                .offset(x: ufoOffsetX, y: ufoOffsetY)
                .scaleEffect(ufoScale)
                .opacity(ufoOpacity)
                .shadow(color: Color.purple.opacity(0.5), radius: 25)
                .animation(.easeOut(duration: 1.2), value: ufoOffsetX)
                .animation(.easeInOut(duration: 0.8), value: ufoScale)
                .animation(.easeInOut(duration: 0.8), value: ufoOpacity)

     
            if starBlink {
                Image(systemName: "sparkle")
                    .font(.system(size: 50))
                    .foregroundColor(.white)
                    .opacity(starBlink ? 1 : 0)
                    .transition(.opacity)
            }

     
            VStack {
                Spacer()

                Text("MarsLens")
                    .font(.system(size: 42, weight: .heavy, design: .rounded))
                    .foregroundColor(.white)
                    .shadow(color: Color.red.opacity(0.6), radius: 15)
                    .opacity(titleOpacity)
                    .scaleEffect(titleScale)

                Spacer()
            }
        }
        .onAppear { animate() }
    }

    private func animate() {


        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
            withAnimation(.easeOut(duration: 1.0)) {
                titleOpacity = 1.0
                titleScale = 1.1
            }
            withAnimation(.easeInOut(duration: 0.6).delay(0.9)) {
                titleScale = 1.0
            }
        }

   
        withAnimation(.easeOut(duration: 1.1)) {
            ufoOffsetX = 0
        }


        DispatchQueue.main.asyncAfter(deadline: .now() + 1.1) {
            withAnimation(.easeInOut(duration: 0.3)) {
                ufoOffsetY = -10
            }
            withAnimation(.easeInOut(duration: 0.3).delay(0.3)) {
                ufoOffsetY = 0
            }
        }


        DispatchQueue.main.asyncAfter(deadline: .now() + 1.4) {
            withAnimation(.easeIn(duration: 1.1)) {
                ufoScale = 0.08
                ufoOpacity = 0.0
                ufoOffsetY = -200
            }
        }

        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.3) {
            withAnimation(.easeOut(duration: 0.6)) {
                starBlink = true
            }
        }

       
        DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
            withAnimation(.easeInOut(duration: 0.6)) {
                starBlink = false
            }
        }
    }
}
