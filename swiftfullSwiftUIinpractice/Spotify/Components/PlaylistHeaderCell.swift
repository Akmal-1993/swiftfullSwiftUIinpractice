//
//  PlaylistHeaderCell.swift
//  swiftfullSwiftUIinpractice
//
//  Created by Akmal on 27/12/25.
//

import SwiftUI
import SwiftfulUI

struct PlaylistHeaderCell: View {
    var height: CGFloat = 300
    var title:String = "Some playlist title goes here"
    var subtitle:String = "Subtitle goes hear"
    var imageName:String = Constants.randomImage
    
    
    var body: some View {


   ImageLoaderView(urlString: imageName)
            .overlay (
                VStack(alignment: .leading, spacing: 8) {
                    Text(subtitle)
                        .font(.headline)
                    Text(title)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                }
                    .foregroundStyle(.spotifyWhite)
                    .padding(16)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(
                        LinearGradient(colors: [.black.opacity(0), .black.opacity(0.7)], startPoint: .top, endPoint: .bottom)
                    )
                   
                ,alignment: .bottomLeading
                    
                
            )
             .asStretchyHeader(startingHeight: height)
           

    }
}

#Preview {
    
    ZStack{
        Color.black.ignoresSafeArea()
        ScrollView {
            PlaylistHeaderCell()
        }
        .ignoresSafeArea()
    }
  
}
