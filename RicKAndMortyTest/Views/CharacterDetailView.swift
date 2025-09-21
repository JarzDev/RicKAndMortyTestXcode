//
//  CharacterDetailView.swift
//  RicKAndMortyTest
//
//  Created by Rick and Morty App
//  Copyright © 2025 Rick and Morty iOS. All rights reserved.
//

import SwiftUI

struct CharacterDetailView: View {
    let character: Character
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack {
            // Fondo con efecto glass
            GlassEffectView()
            
            ScrollView {
                VStack(spacing: 20) {
                    // Header con imagen
                    headerSection
                    
                    // Información básica
                    basicInfoSection
                    
                    // Información de ubicación
                    locationInfoSection
                    
                    // Información adicional
                    additionalInfoSection
                }
                .padding(.horizontal)
                .padding(.top, 20)
            }
        }
        .navigationTitle(character.name)
        .navigationBarTitleDisplayMode(.inline)
        .preferredColorScheme(.dark)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Compartir") {
                    shareCharacter()
                }
                .foregroundColor(.white)
            }
        }
    }
    
    // MARK: - Header Section
    private var headerSection: some View {
        VStack(spacing: 16) {
            // Imagen del personaje
            AsyncImage(url: URL(string: character.image)) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            } placeholder: {
                Rectangle()
                    .fill(.ultraThinMaterial)
                    .overlay(
                        Image(systemName: "person.circle")
                            .font(.system(size: 60))
                            .foregroundColor(.white.opacity(0.5))
                    )
            }
            .frame(width: 200, height: 200)
            .clipShape(Circle())
            .overlay(
                Circle()
                    .stroke(
                        LinearGradient(
                            colors: [.white.opacity(0.3), .clear],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 2
                    )
            )
            .shadow(color: .black.opacity(0.3), radius: 10, x: 0, y: 5)
            
            // Nombre del personaje
            TextWithBackground(
                character.name,
                font: .largeTitle.bold(),
                backgroundColor: .blue.opacity(0.8)
            )
            
            // Status con indicador
            StatusIndicator(status: character.status)
        }
    }
    
    // MARK: - Basic Info Section
    private var basicInfoSection: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: 12) {
                sectionTitle("📊 Información Básica")
                
                infoRow("Especie:", character.species, icon: "🧬")
                
                if !character.type.isEmpty {
                    infoRow("Tipo:", character.type, icon: "🔬")
                }
                
                infoRow("Género:", character.gender, icon: character.genderEmoji)
                infoRow("Estado:", character.status, icon: character.statusEmoji)
            }
        }
    }
    
    // MARK: - Location Info Section
    private var locationInfoSection: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: 12) {
                sectionTitle("📍 Ubicaciones")
                
                infoRow("Origen:", character.origin.name, icon: "🌍")
                infoRow("Última ubicación:", character.location.name, icon: "📍")
            }
        }
    }
    
    // MARK: - Additional Info Section
    private var additionalInfoSection: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: 12) {
                sectionTitle("ℹ️ Información Adicional")
                
                infoRow("Episodios:", "\(character.episode.count)", icon: "📺")
                
                if !character.created.isEmpty {
                    let createdDate = formatDate(character.created)
                    infoRow("Creado:", createdDate, icon: "📅")
                }
                
                infoRow("ID:", "\(character.id)", icon: "#️⃣")
            }
        }
    }
    
    // MARK: - Helper Views
    private func sectionTitle(_ title: String) -> some View {
        Text(title)
            .font(.headline)
            .foregroundColor(.white)
            .padding(.bottom, 4)
    }
    
    private func infoRow(_ label: String, _ value: String, icon: String) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Text(icon)
                .font(.title2)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(label)
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.7))
                
                TextWithBackground(
                    value,
                    font: .body,
                    backgroundColor: .white.opacity(0.1)
                )
            }
            
            Spacer()
        }
    }
    
    // MARK: - Helper Methods
    private func formatDate(_ dateString: String) -> String {
        let formatter = ISO8601DateFormatter()
        if let date = formatter.date(from: dateString) {
            let displayFormatter = DateFormatter()
            displayFormatter.dateStyle = .medium
            return displayFormatter.string(from: date)
        }
        return dateString
    }
    
    private func shareCharacter() {
        let text = "¡Mira este personaje de Rick and Morty!\n\n\(character.name)\nEstado: \(character.status)\nEspecie: \(character.species)"
        
        let activityVC = UIActivityViewController(
            activityItems: [text],
            applicationActivities: nil
        )
        
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first {
            window.rootViewController?.present(activityVC, animated: true)
        }
    }
}

// MARK: - Preview
struct CharacterDetailView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack {
            CharacterDetailView(character: Character.mockCharacter)
        }
    }
}
