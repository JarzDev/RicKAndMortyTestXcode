//
//  CharacterViewModel.swift
//  RicKAndMortyTest
//
//  Created by Rick and Morty App
//  Copyright © 2025 Rick and Morty iOS. All rights reserved.
//

import Foundation
import SwiftUI
import Combine

@MainActor
class CharacterViewModel: ObservableObject {
    // MARK: - Published Properties
    @Published var characters: [Character] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    @Published var searchText: String = ""
    @Published var hasMorePages: Bool = true
    
    // MARK: - Private Properties
    private let api = RickAndMortyAPI.shared
    private var currentPage = 1
    private var totalPages = 1
    private var isSearching = false
    
    // MARK: - Initialization
    init() {
        Task {
            await loadCharacters()
        }
    }
    
    // MARK: - Public Methods
    func loadCharacters() async {
        guard !isLoading else { return }
        
        isLoading = true
        errorMessage = nil
        
        do {
            let response = try await api.fetchCharacters(
                page: 1,
                name: searchText.isEmpty ? nil : searchText
            )
            
            characters = response.results
            currentPage = 1
            totalPages = response.info.pages
            hasMorePages = currentPage < totalPages
            
        } catch {
            errorMessage = error.localizedDescription
            characters = []
        }
        
        isLoading = false
    }
    
    func loadMoreCharacters() async {
        guard !isLoading && hasMorePages else { return }
        
        isLoading = true
        
        do {
            let nextPage = currentPage + 1
            let response = try await api.fetchCharacters(
                page: nextPage,
                name: searchText.isEmpty ? nil : searchText
            )
            
            characters.append(contentsOf: response.results)
            currentPage = nextPage
            hasMorePages = currentPage < totalPages
            
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
    
    func searchCharacters() async {
        currentPage = 1
        await loadCharacters()
    }
    
    func clearSearch() async {
        searchText = ""
        await loadCharacters()
    }
    
    // MARK: - Helper Methods
    func shouldLoadMore(for character: Character) -> Bool {
        guard let lastCharacter = characters.last else { return false }
        return character.id == lastCharacter.id && hasMorePages
    }
}

// MARK: - Character Detail ViewModel
@MainActor
class CharacterDetailViewModel: ObservableObject {
    @Published var character: Character? = nil
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    
    private let api = RickAndMortyAPI.shared
    
    func loadCharacter(id: Int) async {
        isLoading = true
        errorMessage = nil
        
        do {
            character = try await api.fetchCharacter(id: id)
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
}

// MARK: - Search Debouncer
class SearchDebouncer: ObservableObject {
    @Published var searchText: String = ""
    private var debounceTimer: Timer?
    private var cancellables = Set<AnyCancellable>()
    
    init(delay: TimeInterval = 0.5, action: @escaping (String) -> Void) {
        $searchText
            .sink { [weak self] text in
                self?.debounceTimer?.invalidate()
                self?.debounceTimer = Timer.scheduledTimer(withTimeInterval: delay, repeats: false) { _ in
                    action(text)
                }
            }
            .store(in: &cancellables)
    }
}
