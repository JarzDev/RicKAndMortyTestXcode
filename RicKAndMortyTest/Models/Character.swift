//
//  Character.swift
//  RicKAndMortyTest
//
//  Created by Rick and Morty App
//  Copyright © 2025 Rick and Morty iOS. All rights reserved.
//

import Foundation

// MARK: - Character Model
struct Character: Codable, Identifiable {
    let id: Int
    let name: String
    let status: String
    let species: String
    let type: String
    let gender: String
    let origin: Location
    let location: Location
    let image: String
    let episode: [String]
    let url: String
    let created: String
}

// MARK: - Location Model
struct Location: Codable {
    let name: String
    let url: String
}

// MARK: - API Response Model
struct ApiResponse: Codable {
    let info: Info
    let results: [Character]
}

// MARK: - Info Model
struct Info: Codable {
    let count: Int
    let pages: Int
    let next: String?
    let prev: String?
}

// MARK: - Character Extensions
extension Character {
    var statusColor: String {
        switch status.lowercased() {
        case "alive":
            return "green"
        case "dead":
            return "red"
        default:
            return "gray"
        }
    }
    
    var statusEmoji: String {
        switch status.lowercased() {
        case "alive":
            return "🟢"
        case "dead":
            return "🔴"
        default:
            return "⚪"
        }
    }
    
    var genderEmoji: String {
        switch gender.lowercased() {
        case "male":
            return "👨"
        case "female":
            return "👩"
        case "genderless":
            return "🤖"
        default:
            return "❓"
        }
    }
}

// MARK: - Mock Data for Previews
extension Character {
    static let mockCharacter = Character(
        id: 1,
        name: "Rick Sanchez",
        status: "Alive",
        species: "Human",
        type: "",
        gender: "Male",
        origin: Location(name: "Earth (C-137)", url: ""),
        location: Location(name: "Citadel of Ricks", url: ""),
        image: "https://rickandmortyapi.com/api/character/avatar/1.jpeg",
        episode: [],
        url: "",
        created: "2017-11-04T18:48:46.250Z"
    )
    
    static let mockCharacters = [
        mockCharacter,
        Character(
            id: 2,
            name: "Morty Smith",
            status: "Alive",
            species: "Human",
            type: "",
            gender: "Male",
            origin: Location(name: "unknown", url: ""),
            location: Location(name: "Citadel of Ricks", url: ""),
            image: "https://rickandmortyapi.com/api/character/avatar/2.jpeg",
            episode: [],
            url: "",
            created: "2017-11-04T18:50:21.651Z"
        )
    ]
}
