//
//  RickAndMortyAPI.swift
//  RicKAndMortyTest
//
//  Created by Rick and Morty App
//  Copyright © 2025 Rick and Morty iOS. All rights reserved.
//

import Foundation
import Combine

// MARK: - API Service
class RickAndMortyAPI {
    static let shared = RickAndMortyAPI()
    
    private let baseURL = "https://rickandmortyapi.com/api"
    private let session = URLSession.shared
    
    private init() {}
    
    // MARK: - Fetch Characters
    func fetchCharacters(page: Int = 1, name: String? = nil) async throws -> ApiResponse {
        var components = URLComponents(string: "\(baseURL)/character")!
        
        var queryItems: [URLQueryItem] = [
            URLQueryItem(name: "page", value: "\(page)")
        ]
        
        if let name = name, !name.isEmpty {
            queryItems.append(URLQueryItem(name: "name", value: name))
        }
        
        components.queryItems = queryItems
        
        guard let url = components.url else {
            throw APIError.invalidURL
        }
        
        let (data, response) = try await session.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw APIError.invalidResponse
        }
        
        guard httpResponse.statusCode == 200 else {
            if httpResponse.statusCode == 404 {
                throw APIError.noResults
            }
            throw APIError.serverError(httpResponse.statusCode)
        }
        
        do {
            let apiResponse = try JSONDecoder().decode(ApiResponse.self, from: data)
            return apiResponse
        } catch {
            throw APIError.decodingError(error)
        }
    }
    
    // MARK: - Fetch Character by ID
    func fetchCharacter(id: Int) async throws -> Character {
        guard let url = URL(string: "\(baseURL)/character/\(id)") else {
            throw APIError.invalidURL
        }
        
        let (data, response) = try await session.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw APIError.invalidResponse
        }
        
        do {
            let character = try JSONDecoder().decode(Character.self, from: data)
            return character
        } catch {
            throw APIError.decodingError(error)
        }
    }
}

// MARK: - API Errors
enum APIError: LocalizedError {
    case invalidURL
    case invalidResponse
    case noResults
    case serverError(Int)
    case decodingError(Error)
    case networkError(Error)
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "URL inválida"
        case .invalidResponse:
            return "Respuesta inválida del servidor"
        case .noResults:
            return "No se encontraron resultados"
        case .serverError(let code):
            return "Error del servidor: \(code)"
        case .decodingError(let error):
            return "Error al procesar datos: \(error.localizedDescription)"
        case .networkError(let error):
            return "Error de red: \(error.localizedDescription)"
        }
    }
}

// MARK: - Network Manager
@MainActor
class NetworkManager: ObservableObject {
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    
    func performRequest<T>(_ request: @escaping () async throws -> T) async -> T? {
        isLoading = true
        errorMessage = nil
        
        do {
            let result = try await request()
            isLoading = false
            return result
        } catch {
            isLoading = false
            errorMessage = error.localizedDescription
            return nil
        }
    }
}
