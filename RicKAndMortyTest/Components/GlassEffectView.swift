//
//  GlassEffectView.swift
//  RicKAndMortyTest
//
//  Created by Rick and Morty App
//  Copyright © 2025 Rick and Morty iOS. All rights reserved.
//

import SwiftUI

// MARK: - Glass Effect Background
struct GlassEffectView: View {
    var body: some View {
        ZStack {
            // Fondo espacial con gradiente
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 0.05, green: 0.05, blue: 0.2),  // Azul muy oscuro
                    Color(red: 0.1, green: 0.05, blue: 0.3),   // Púrpura oscuro
                    Color(red: 0.2, green: 0.1, blue: 0.4),    // Púrpura medio
                    Color(red: 0.05, green: 0.2, blue: 0.1)    // Verde oscuro
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            
            // Partículas animadas
            ParticleView()
            
            // Efecto de desenfoque
            Rectangle()
                .fill(.ultraThinMaterial)
                .opacity(0.3)
        }
        .ignoresSafeArea()
    }
}

// MARK: - Glass Card
struct GlassCard<Content: View>: View {
    let content: Content
    
    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }
    
    var body: some View {
        content
            .padding()
            .background {
                RoundedRectangle(cornerRadius: 16)
                    .fill(.ultraThinMaterial)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(
                                LinearGradient(
                                    colors: [
                                        .white.opacity(0.3),
                                        .clear,
                                        .white.opacity(0.1)
                                    ],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 1
                            )
                    )
            }
            .shadow(color: .black.opacity(0.3), radius: 10, x: 0, y: 5)
    }
}

// MARK: - Glass Search Bar
struct GlassSearchBar: View {
    @Binding var text: String
    var placeholder: String = "Buscar personajes..."
    var onSearchCommitted: (() -> Void)?
    
    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.white.opacity(0.7))
            
            TextField(placeholder, text: $text)
                .textFieldStyle(PlainTextFieldStyle())
                .foregroundColor(.white)
                .onSubmit {
                    onSearchCommitted?()
                }
            
            if !text.isEmpty {
                Button(action: {
                    text = ""
                    onSearchCommitted?()
                }) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(.white.opacity(0.7))
                }
            }
        }
        .padding()
        .background {
            RoundedRectangle(cornerRadius: 12)
                .fill(.ultraThinMaterial)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(.white.opacity(0.2), lineWidth: 1)
                )
        }
    }
}

// MARK: - Status Indicator
struct StatusIndicator: View {
    let status: String
    
    var body: some View {
        HStack(spacing: 4) {
            Circle()
                .fill(statusColor)
                .frame(width: 8, height: 8)
            
            Text(status)
                .font(.caption)
                .foregroundColor(.white)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(.ultraThinMaterial, in: Capsule())
        }
    }
    
    private var statusColor: Color {
        switch status.lowercased() {
        case "alive":
            return .green
        case "dead":
            return .red
        default:
            return .gray
        }
    }
}

// MARK: - Text with Background
struct TextWithBackground: View {
    let text: String
    let font: Font
    let backgroundColor: Color
    
    init(_ text: String, font: Font = .body, backgroundColor: Color = .black.opacity(0.6)) {
        self.text = text
        self.font = font
        self.backgroundColor = backgroundColor
    }
    
    var body: some View {
        Text(text)
            .font(font)
            .foregroundColor(.white)
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(backgroundColor, in: Capsule())
    }
}

// MARK: - Particle Animation View
struct ParticleView: View {
    @State private var particles: [Particle] = []
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                ForEach(particles) { particle in
                    Circle()
                        .fill(particle.color)
                        .frame(width: particle.size, height: particle.size)
                        .position(particle.position)
                        .opacity(particle.opacity)
                        .animation(
                            Animation.linear(duration: particle.duration)
                                .repeatForever(autoreverses: false),
                            value: particle.position
                        )
                }
            }
        }
        .onAppear {
            createParticles()
        }
    }
    
    private func createParticles() {
        particles = (0..<20).map { _ in
            Particle()
        }
        
        // Animar partículas
        Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { _ in
            for i in particles.indices {
                particles[i].updatePosition()
            }
        }
    }
}

// MARK: - Particle Model
struct Particle: Identifiable {
    let id = UUID()
    var position: CGPoint
    var size: CGFloat
    var color: Color
    var opacity: Double
    var duration: Double
    var velocity: CGPoint
    
    init() {
        self.position = CGPoint(
            x: CGFloat.random(in: 0...UIScreen.main.bounds.width),
            y: CGFloat.random(in: 0...UIScreen.main.bounds.height)
        )
        self.size = CGFloat.random(in: 2...6)
        self.color = [Color.blue, Color.purple, Color.green, Color.cyan].randomElement() ?? .blue
        self.opacity = Double.random(in: 0.3...0.8)
        self.duration = Double.random(in: 3...8)
        self.velocity = CGPoint(
            x: CGFloat.random(in: -1...1),
            y: CGFloat.random(in: -1...1)
        )
    }
    
    mutating func updatePosition() {
        position.x += velocity.x
        position.y += velocity.y
        
        // Wrap around screen
        if position.x < 0 { position.x = UIScreen.main.bounds.width }
        if position.x > UIScreen.main.bounds.width { position.x = 0 }
        if position.y < 0 { position.y = UIScreen.main.bounds.height }
        if position.y > UIScreen.main.bounds.height { position.y = 0 }
    }
}
