//
//  SpotifyHomeView.swift
//  swiftfullSwiftUIinpractice
//
//  Created by Akmal on 23/12/25.
//

import SwiftUI
import SwiftfulUI

struct SpotifyHomeView: View {
    @State private var currentUser: User? = nil
    @State private var selectedCategory: Category? = nil
    @State private var products: [Product] = []
    
    
    var body: some View {
        ZStack{
            Color.spotifyBlack.ignoresSafeArea()
            ScrollView(.vertical){
                
                LazyVStack(spacing: 1, pinnedViews: [.sectionHeaders], content: {
                    Section {
                        VStack {
                            reacntsSection
                            
                        }
                        .padding(.horizontal, 16)
                        
                        ForEach(0..<10){ _ in
                          Rectangle()
                                .fill(Color.red)
                                .frame(width: 200, height: 200)
                        }
                    }header: {
                        header
                    }
                  
                    
                })
                
                .padding(.top, 8)
            }
            .scrollIndicators(.hidden)
            .clipped()
          
        }
        .task {
            await getData()
        }
        .toolbar(.hidden, for: .navigationBar)
    }
  
      
    private func getData() async {
        do {
            currentUser = try await DatabaseHelper().getUsers().first
            products = try await Array(DatabaseHelper().getProducts().prefix(8))
            
        } catch {
            
        }
    }
    private var  header: some View {
        HStack (spacing: 0){
            
            ZStack{
                if let currentUser {
                    ImageLoaderView(urlString: currentUser.image)
                        .frame(width: 30, height: 30)
                        .background(.spotifyWhite)
                        .clipShape(Circle())
                        .onTapGesture {
                            
                        }
                    
                }
            }
            .frame(width: 35, height: 40)
           
            ScrollView(.horizontal){
                HStack{
                    ForEach(Category.allCases) { category in
                       SportfyCategoryCell(
                        title: category.rawValue.capitalized,
                        isSelected: category == selectedCategory
                       )
                        
                       .onTapGesture {
                           selectedCategory = category
                       }
                    }
                }
                .padding(.horizontal,16)
            }
            
            .scrollIndicators(.hidden)
            
        }
        .padding(.vertical, 24)
        .padding(.leading,7)
        .background(Color.spotifyBlack)
    }
      
    
    
    
    private var reacntsSection: some View {
        NonLazyVGrid(columns: 2, alignment: .center, spacing: 10, items: products) {
            product in
            if let product {
                SpotifyRecentsCell(
                    imgageName: product.firstImage,
                    title: product.title
                )
            }

        }
    }
}

#Preview {
    SpotifyHomeView()
}
