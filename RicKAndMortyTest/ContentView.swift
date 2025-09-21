//
//  ContentView.swift
//  RicKAndMortyTest
//
//  Created by Jose A Ramirez Z on 21-09-25.
//

import SwiftUI

// MARK: - Content View (Alternative Main View)
struct ContentView: View {
    @State private var showIntro = true
    
    var body: some View {
        if showIntro {
            IntroView(showIntro: $showIntro)
        } else {
            CharacterListView()
        }
    }
}

// MARK: - Preview
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
