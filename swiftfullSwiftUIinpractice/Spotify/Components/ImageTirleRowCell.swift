//
//  ImageTirleRowCell.swift
//  swiftfullSwiftUIinpractice
//
//  Created by Akmal on 27/12/25.
//

import SwiftUI

struct ImageTirleRowCell: View {
    
    var imageSize: CGFloat = 100
    var imageName: String = Constants.randomImage
    var title: String = "Some Item Name"
    var body: some View {
        VStack(alignment: .leading, spacing: 8){
            ImageLoaderView(urlString: imageName)
                .frame(width: imageSize, height: imageSize)
            Text(title)
                .font(.callout)
                .foregroundStyle(.spotifyLinghtGray)
                .lineLimit(2)
                .padding(4)
        }
        .frame(width: imageSize)
        
    }
}

#Preview {
    
    ZStack{
        Color.black.ignoresSafeArea()
        ImageTirleRowCell()
    }
    
    
}
