//
//  SpotifyNewReleaseCell.swift
//  swiftfullSwiftUIinpractice
//
//  Created by Akmal on 26/12/25.
//

import SwiftUI

struct SpotifyNewReleaseCell: View {
    var ImageName: String = Constants.randomImage
    var headline : String? = "new release from"
    var subheadline: String? = "some Artist"
    var title: String? = "some Playlist"
    var subtitle: String? = "sing title title title title title title titletitle title title title v"
    var onAddToPlaylistPressed: (()-> Void)? = nil
    var onPlayPressed: (()-> Void)? = nil
    
    var body: some View{
        
        VStack(spacing: 16){
            
            HStack{
                ImageLoaderView(urlString: ImageName)
                    .frame(width: 50, height: 50)
                    .clipShape(Circle())
                
                VStack(alignment: .leading,  spacing: 2,  ){
                    if let headline {
                        Text (headline)
                            .foregroundStyle(.spotifyLinghtGray)
                            .font(.callout)
                    }
                    
                    if let subheadline {
                        Text(subheadline)
                            .font(.title2)
                            .fontWeight(.medium)
                            .foregroundStyle(.spotifyWhite)
                    }
                }
            }
            
            .frame(maxWidth: .infinity , alignment: .leading)
            
            
            HStack{
                
                
                ImageLoaderView(urlString: ImageName)
                    .frame(width: 140, height: 140)
                
                
                VStack (alignment: .leading, spacing: 20){
                    VStack(alignment: .leading, spacing: 5){
                        
                        if let title {
                            Text(title)
                                .fontWeight(.semibold)
                                .foregroundStyle(.spotifyWhite)
                                .lineLimit(1)
                        }
                        
                        if let subtitle {
                            Text(subtitle)
                                .foregroundStyle(.spotifyLinghtGray)
                                .lineLimit(2)
                        }
                        
                    }
                    
                    .font(.callout)
                    
                    HStack (spacing: 0, ){
                        Image(systemName: "plus.circle")
                            .foregroundStyle(.spotifyLinghtGray)
                            .font(.title3)
                        
                            .background(.black.opacity(0.001))
                            .offset(x: -4)
                            .onTapGesture {
                                onAddToPlaylistPressed?()
                            }
                            .frame(maxWidth: .infinity , alignment: .leading)
                        Image(systemName: "play.circle.fill")
                            .foregroundStyle(.spotifyWhite)
                            .font(.title)
                        
                        
                        
                    }
                    .padding(2)
                    
                }
                .padding(.trailing, 22)
                .padding(14)
            }
            .themeColors(isSelected: false)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            .onTapGesture {
                onPlayPressed?()
            }
        }
        
        
        
    }
}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        SpotifyNewReleaseCell()
    }
}
