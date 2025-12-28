//
//  PlaylistDescriptionCell.swift
//  swiftfullSwiftUIinpractice
//
//  Created by Akmal on 27/12/25.
//

import SwiftUI

struct PlaylistDescriptionCell: View {
    
    var desriptionText: String = Product.mock.description
    var userName:String = "Uzbek"
    var subheadline:String = "Some headline goes here"
    var onAddToPlaylistPressed: (()-> Void)? = nil
    var onSharePressed: (()-> Void)? = nil
    var onElliosisPressed: (()-> Void)? = nil
    var onShufflePressed: (()-> Void)? = nil
    var onPlayPressed: (()-> Void)? = nil
    
    var body: some View {
        
        VStack(alignment: .leading, spacing: 8) {
            
            Text(desriptionText)
                .foregroundStyle(.spotifyLinghtGray)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            madeForYouSection
            
            Text(subheadline)
            buttonRow
            
            
        }
        .font(.callout)
        .fontWeight(.medium)
        .foregroundStyle(.spotifyLinghtGray)
        
    }
    
    
    func iconButton (
        systemName: String
    ) -> some View {
        
        Image(systemName: systemName)
            .padding(8)
           // .background(Color.red)
            .onTapGesture {
             //   action()
            }
    }
    private var madeForYouSection: some View {
        
        HStack(spacing: 8) {
            Image(systemName: "applelogo")
                .foregroundStyle(.spotifyGreen)
            
            Group {
                Text("Made for ")
                Text(userName)
                    .bold()
                    .foregroundStyle(.spotifyWhite)
            }
            
        }
   
        
    }
    
    private var buttonRow: some View {
        
        HStack(spacing: 0 ){
            HStack( spacing: 0){
                Image(systemName: "plus.circle")
                    .padding(8)
                //   .background(Color.red)
                    .onTapGesture {
                        
                    }
                
                
                iconButton(systemName: "arrow.down.circle")
                iconButton(systemName: "square.and.arrow.up")
                iconButton(systemName: "ellipsis")
                    
                
            }
            .offset(x: -8)
            .frame(maxWidth: .infinity, alignment: .leading)
            
            HStack(){
                Image(systemName: "shuffle")
                    .font(.system(size: 24))
                    .onTapGesture {
                        
                    }
                Image(systemName: "play.circle.fill")
                    .font(.system(size: 46))
                    .foregroundStyle(.green)
                    .onTapGesture {
                        
                    }
                
                
            }
            
        }
        .font(.title2)
    }
    
}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        PlaylistDescriptionCell()
            .padding()
    }
    
}

