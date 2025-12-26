//
//  SpotifyRecentsCell.swift
//  swiftfullSwiftUIinpractice
//
//  Created by Akmal on 25/12/25.
//

import SwiftUI
import SwiftfulUI

struct SpotifyRecentsCell: View {
    
    var imgageName: String = Constants.randomImage
    var title = "Some random title "
    
    
    var body: some View {
  
        HStack(spacing: 16){
            ImageLoaderView(urlString: imgageName)
                .frame(width: 55,height: 55)
            Text(title )
                .font(.callout)
                .fontWeight(.semibold)
                .lineLimit(2)
        }
      
        .padding(.trailing, 8)
        .frame(maxWidth: .infinity,alignment: .leading)
        .themeColors(isSelected: false)
        .clipShape(RoundedRectangle(cornerRadius: 6))
    }
}


#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        
        VStack{
            HStack{
                SpotifyRecentsCell()
                SpotifyRecentsCell()
            }
            
            HStack{
                SpotifyRecentsCell()
                SpotifyRecentsCell()
            }
        }
       
    }
 
}
