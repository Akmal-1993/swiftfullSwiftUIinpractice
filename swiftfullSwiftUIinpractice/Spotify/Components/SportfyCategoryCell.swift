//
//  SportfyCategoryCell.swift
//  swiftfullSwiftUIinpractice
//
//  Created by Akmal on 23/12/25.
//

import SwiftUI

struct SportfyCategoryCell: View {
    
    var title: String = "All"
    var isSelected: Bool = false
    
    var body: some View {
        Text(title)
            .font(.callout)
            .frame(minWidth: 35)
            .padding(.vertical, 8)
            .padding(.horizontal, 10)
            .background(isSelected ? .spotifyGreen : .spotifyDarkGray)
            .foregroundStyle(isSelected ? .spotifyBlack : .spotifyWhite)
            .clipShape(RoundedRectangle(cornerRadius: 16))
        }
        
}

#Preview {
    ZStack{
        Color.black.ignoresSafeArea()
        
        VStack(spacing: 40){
            
            SportfyCategoryCell(title: "akmal")
                
           
            SportfyCategoryCell(isSelected: true)
            
            
            
        }
    }
}
