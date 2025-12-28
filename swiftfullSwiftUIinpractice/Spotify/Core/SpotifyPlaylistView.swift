//
//  SpotifyPlaylistView.swift
//  swiftfullSwiftUIinpractice
//
//  Created by Akmal on 27/12/25.
//

import SwiftUI

struct SpotifyPlaylistView: View {
    var product: Product = .mock
    var user: User = .mock
    
    var body: some View {
        ZStack {
            Color.spotifyBlack.ignoresSafeArea()
            
            
            ScrollView(.vertical) {
                
                LazyVStack(spacing: 12){
                    PlaylistHeaderCell(height: 250, title: product.title, subtitle: product._brand, imageName: product.thumbnail)
                }
                
                PlaylistDescriptionCell(desriptionText: product.description, userName: "Uzbek", subheadline: product.category, onAddToPlaylistPressed: nil, onSharePressed: nil, onElliosisPressed: nil, onShufflePressed: nil, onPlayPressed: nil)
            }
            
            
        }
    }
}

#Preview {
    SpotifyPlaylistView()
}
