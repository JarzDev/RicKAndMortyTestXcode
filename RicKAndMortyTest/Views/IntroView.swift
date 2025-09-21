//
//  IntroView.swift
//  RicKAndMortyTest
//
//  Created by Rick and Morty App
//  Copyright © 2025 Rick and Morty iOS. All rights reserved.
//

import SwiftUI

struct IntroView: View {
    @State private var isAnimating = false
    @State private var showLogo = false
    @State private var logoScale: CGFloat = 0.5
    @State private var logoOpacity: Double = 0.0
    @Binding var showIntro: Bool
    
    var body: some View {
        ZStack {
            // Fondo con efecto glass
            GlassEffectView()
            
            // Animaciones espirales
            SpiralAnimationView(isAnimating: $isAnimating)
            
            // Logo
            VStack {
                Spacer()
                
                if showLogo {
                    // Intentar cargar logo personalizado, si no existe usar placeholder
                    if let logoImage = UIImage(named: "ramlogo") {
                        Image(uiImage: logoImage)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(maxWidth: .infinity)
                            .frame(height: 120)
                            .padding(.horizontal, 32)
                            .scaleEffect(logoScale)
                            .opacity(logoOpacity)
                    } else {
                        // Placeholder si no existe la imagen
                        RoundedRectangle(cornerRadius: 16)
                            .fill(
                                LinearGradient(
                                    colors: [
                                        Color.green.opacity(logoOpacity),
                                        Color.blue.opacity(logoOpacity)
                                    ],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(maxWidth: .infinity)
                            .frame(height: 120)
                            .padding(.horizontal, 32)
                            .overlay(
                                Text("RICK & MORTY")
                                    .font(.title2.bold())
                                    .foregroundColor(.white.opacity(logoOpacity))
                            )
                            .scaleEffect(logoScale)
                    }
                }
                
                Spacer()
                
                // Indicador de carga
                if isAnimating {
                    HStack(spacing: 8) {
                        ForEach(0..<3) { index in
                            Circle()
                                .fill(.white.opacity(0.7))
                                .frame(width: 8, height: 8)
                                .scaleEffect(isAnimating ? 1.0 : 0.5)
                                .animation(
                                    Animation.easeInOut(duration: 0.6)
                                        .repeatForever()
                                        .delay(Double(index) * 0.2),
                                    value: isAnimating
                                )
                        }
                    }
                    .padding(.bottom, 50)
                }
            }
        }
        .onAppear {
            startIntroSequence()
        }
    }
    
    private func startIntroSequence() {
        // Iniciar animaciones espirales inmediatamente
        isAnimating = true
        
        // Mostrar logo a los 2.5 segundos con fade-in
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
            showLogo = true
            withAnimation(.easeInOut(duration: 1.5)) {
                logoScale = 1.0
                logoOpacity = 1.0
            }
        }
        
        // Finalizar intro después de 5 segundos
        DispatchQueue.main.asyncAfter(deadline: .now() + 5.0) {
            withAnimation(.easeInOut(duration: 0.5)) {
                showIntro = false
            }
        }
    }
}

// MARK: - Spiral Animation View
struct SpiralAnimationView: View {
    @Binding var isAnimating: Bool
    @State private var rotation: Double = 0
    @State private var scale: CGFloat = 1.0
    
    var body: some View {
        ZStack {
            // Múltiples círculos concéntricos
            ForEach(0..<5) { index in
                Circle()
                    .stroke(
                        LinearGradient(
                            colors: [
                                .blue.opacity(0.3),
                                .purple.opacity(0.2),
                                .green.opacity(0.1),
                                .clear
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 2
                    )
                    .frame(width: CGFloat(100 + index * 50))
                    .rotationEffect(.degrees(rotation + Double(index * 30)))
                    .scaleEffect(scale)
                    .opacity(isAnimating ? 0.8 : 0.0)
            }
            
            // Partículas orbitales
            ForEach(0..<8) { index in
                Circle()
                    .fill(Color.cyan.opacity(0.6))
                    .frame(width: 4, height: 4)
                    .offset(x: 80)
                    .rotationEffect(.degrees(rotation * 2 + Double(index * 45)))
                    .opacity(isAnimating ? 1.0 : 0.0)
            }
        }
        .onAppear {
            if isAnimating {
                startSpiral()
            }
        }
        .onChange(of: isAnimating) { animating in
            if animating {
                startSpiral()
            }
        }
    }
    
    private func startSpiral() {
        withAnimation(.linear(duration: 8.0).repeatForever(autoreverses: false)) {
            rotation = 360
        }
        
        withAnimation(.easeInOut(duration: 2.0).repeatForever(autoreverses: true)) {
            scale = 1.2
        }
    }
}

// MARK: - Preview
struct IntroView_Previews: PreviewProvider {
    static var previews: some View {
        IntroView(showIntro: .constant(true))
    }
}
