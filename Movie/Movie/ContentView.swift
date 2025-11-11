//
//  ContentView.swift
//  Movie
//
//  Created by COTEMIG on 11/11/25.
//

import SwiftUI


struct Movie: Identifiable {
    var id = UUID()
    var name: String
    var year: Int
    var description: String
    var url_image: String
}


struct ContentView: View {
    var body: some View {
        Text("Hello, world!")
    }
}
