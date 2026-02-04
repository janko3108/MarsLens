//  StarBackground.swift
//  MarsLens-V2
//  Created by Janko Leskovac & Kristijan Nincevic


import SwiftUI

struct StarBackground: View {

    @State private var stars = StarBackground.generateStars()
    @State private var asteroids = StarBackground.generateAsteroids()
    @State private var drift: CGFloat = 0
    @State private var asteroidOffset: CGFloat = 0
    @State private var planetOffset: CGFloat = 0

    var body: some View {
        GeometryReader { geo in
            ZStack {

                
                RadialGradient(
                    gradient: Gradient(colors: [
                        Color(red: 0.05, green: 0.05, blue: 0.15),
                        Color(red: 0.01, green: 0.01, blue: 0.03)
                    ]),
                    center: .center,
                    startRadius: 40,
                    endRadius: 1400
                )
                .ignoresSafeArea()

                
                Color.black.opacity(0.35)
                    .ignoresSafeArea()

                
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [
                                Color(red: 0.5, green: 0.6, blue: 0.95).opacity(0.45),
                                Color(red: 0.2, green: 0.25, blue: 0.55).opacity(0.25)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 240, height: 240)
                    .blur(radius: 18)
                    .offset(x: 160 + planetOffset, y: -200)

                
                ForEach(stars) { star in
                    Circle()
                        .fill(Color.white.opacity(star.opacity))
                        .frame(width: star.size, height: star.size)
                        .offset(x: star.x + drift, y: star.y)
                }

                
                ForEach(asteroids) { rock in
                    Capsule()
                        .fill(Color.white.opacity(0.6))
                        .frame(width: rock.width, height: rock.height)
                        .rotationEffect(.degrees(rock.rotation))
                        .offset(x: rock.x + asteroidOffset, y: rock.y)
                }
            }
            .onAppear {

                
                withAnimation(.linear(duration: 120).repeatForever(autoreverses: false)) {
                    drift = -6000
                }

                
                withAnimation(.linear(duration: 15).repeatForever(autoreverses: false)) {
                    asteroidOffset = -3000
                }

                
                withAnimation(.easeInOut(duration: 9).repeatForever(autoreverses: true)) {
                    planetOffset = -50
                }
            }
        }
        .allowsHitTesting(false)
    }
}

struct Star: Identifiable {
    let id = UUID()
    let x: CGFloat
    let y: CGFloat
    let size: CGFloat
    let opacity: Double
}


struct Asteroid: Identifiable {
    let id = UUID()
    let x: CGFloat
    let y: CGFloat
    let width: CGFloat
    let height: CGFloat
    let rotation: Double
}


extension StarBackground {

    static func generateStars() -> [Star] {
        var arr: [Star] = []
        for _ in 0..<450 {   
            arr.append(
                Star(
                    x: CGFloat.random(in: 0...6000),
                    y: CGFloat.random(in: -100...2500),
                    size: CGFloat.random(in: 1...3),
                    opacity: Double.random(in: 0.35...1.0)
                )
            )
        }
        return arr
    }

    static func generateAsteroids() -> [Asteroid] {
        var arr: [Asteroid] = []
        for _ in 0..<20 {
            arr.append(
                Asteroid(
                    x: CGFloat.random(in: 0...4000),
                    y: CGFloat.random(in: -40...2000),
                    width: CGFloat.random(in: 12...26),
                    height: CGFloat.random(in: 6...14),
                    rotation: Double.random(in: 0...360)
                )
            )
        }
        return arr
    }
}
