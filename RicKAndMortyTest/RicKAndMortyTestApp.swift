//
//  RicKAndMortyTestApp.swift
//  RicKAndMortyTest
//
//  Created by Jose A Ramirez Z on 21-09-25.
//

import SwiftUI

@main
struct RicKAndMortyTestApp: App {
    @State private var showIntro = true
    
    var body: some Scene {
        WindowGroup {
            if showIntro {
                IntroView(showIntro: $showIntro)
                    .preferredColorScheme(.dark)
            } else {
                CharacterListView()
                    .preferredColorScheme(.dark)
            }
        }
    }
}
