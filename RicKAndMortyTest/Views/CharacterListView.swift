//
//  CharacterListView.swift
//  RicKAndMortyTest
//
//  Created by Rick and Morty App
//  Copyright © 2025 Rick and Morty iOS. All rights reserved.
//

import SwiftUI

struct CharacterListView: View {
    @StateObject private var viewModel = CharacterViewModel()
    @State private var searchText = ""
    
    var body: some View {
        NavigationStack {
            ZStack {
                // Fondo con efecto glass
                GlassEffectView()
                
                VStack(spacing: 0) {
                    // Barra de búsqueda
                    searchBar
                        .padding(.horizontal)
                        .padding(.top, 10)
                    
                    // Lista de personajes
                    charactersList
                }
            }
            .navigationTitle("Rick & Morty")
            .navigationBarTitleDisplayMode(.large)
            .preferredColorScheme(.dark)
        }
        .task {
            if viewModel.characters.isEmpty {
                await viewModel.loadCharacters()
            }
        }
    }
    
    // MARK: - Search Bar
    private var searchBar: some View {
        GlassSearchBar(
            text: $searchText,
            placeholder: "Buscar personajes..."
        ) {
            Task {
                viewModel.searchText = searchText
                await viewModel.searchCharacters()
            }
        }
        .onChange(of: searchText) { newValue in
            viewModel.searchText = newValue
            if newValue.isEmpty {
                Task {
                    await viewModel.clearSearch()
                }
            }
        }
    }
    
    // MARK: - Characters List
    private var charactersList: some View {
        ScrollView {
            LazyVStack(spacing: 12) {
                ForEach(viewModel.characters) { character in
                    NavigationLink(destination: CharacterDetailView(character: character)) {
                        CharacterCardView(character: character)
                            .onAppear {
                                if viewModel.shouldLoadMore(for: character) {
                                    Task {
                                        await viewModel.loadMoreCharacters()
                                    }
                                }
                            }
                    }
                    .buttonStyle(PlainButtonStyle())
                }
                
                // Loading indicator
                if viewModel.isLoading {
                    loadingView
                }
                
                // Error message
                if let errorMessage = viewModel.errorMessage {
                    errorView(errorMessage)
                }
            }
            .padding(.horizontal)
            .padding(.top, 10)
        }
        .refreshable {
            await viewModel.loadCharacters()
        }
    }
    
    // MARK: - Loading View
    private var loadingView: some View {
        GlassCard {
            HStack {
                ProgressView()
                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
                Text("Cargando personajes...")
                    .foregroundColor(.white)
            }
            .padding()
        }
    }
    
    // MARK: - Error View
    private func errorView(_ message: String) -> some View {
        GlassCard {
            VStack(spacing: 12) {
                Image(systemName: "exclamationmark.triangle")
                    .font(.largeTitle)
                    .foregroundColor(.orange)
                
                Text("Error")
                    .font(.headline)
                    .foregroundColor(.white)
                
                Text(message)
                    .font(.body)
                    .foregroundColor(.white.opacity(0.8))
                    .multilineTextAlignment(.center)
                
                Button("Reintentar") {
                    Task {
                        await viewModel.loadCharacters()
                    }
                }
                .foregroundColor(.blue)
                .padding(.horizontal, 20)
                .padding(.vertical, 8)
                .background(.ultraThinMaterial, in: Capsule())
            }
            .padding()
        }
    }
}

// MARK: - Character Card View
struct CharacterCardView: View {
    let character: Character
    
    var body: some View {
        GlassCard {
            HStack(spacing: 12) {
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
                                .font(.largeTitle)
                                .foregroundColor(.white.opacity(0.5))
                        )
                }
                .frame(width: 80, height: 80)
                .clipShape(Circle())
                
                // Información del personaje
                VStack(alignment: .leading, spacing: 6) {
                    // Nombre con fondo
                    TextWithBackground(
                        character.name,
                        font: .headline,
                        backgroundColor: .black.opacity(0.7)
                    )
                    
                    // Status con indicador
                    HStack(spacing: 8) {
                        StatusIndicator(status: character.status)
                        
                        TextWithBackground(
                            character.species,
                            font: .caption,
                            backgroundColor: .blue.opacity(0.6)
                        )
                    }
                    
                    // Ubicación
                    if !character.location.name.isEmpty {
                        HStack(spacing: 4) {
                            Image(systemName: "location")
                                .font(.caption)
                                .foregroundColor(.white.opacity(0.7))
                            
                            TextWithBackground(
                                character.location.name,
                                font: .caption,
                                backgroundColor: .green.opacity(0.6)
                            )
                        }
                    }
                }
                
                Spacer()
                
                // Flecha de navegación
                Image(systemName: "chevron.right")
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.5))
            }
        }
    }
}

// MARK: - Preview
struct CharacterListView_Previews: PreviewProvider {
    static var previews: some View {
        CharacterListView()
    }
}
