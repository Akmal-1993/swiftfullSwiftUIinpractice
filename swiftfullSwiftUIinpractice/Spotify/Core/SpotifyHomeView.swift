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
    @State private var productRow: [ProductRow] = []
    
    
    var body: some View {
        ZStack{
            Color.spotifyBlack.ignoresSafeArea()
            ScrollView(.vertical){
                
                LazyVStack(
                    spacing: 1,
                    pinnedViews: [.sectionHeaders],
                    content: {
                        Section {
                            VStack(spacing: 16) {
                                reacntsSection
                                    .padding(.horizontal , 16)
                                
                                if let product = products.first {
                                    newReleaseSection(product: product)
                                        .padding(.horizontal , 16)
                                }
                                
                                listRows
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
            
            var rows: [ProductRow] = []
            // Safely unwrap optional brands; discard nils
            let allBrands: Set<String> = Set(products.compactMap { $0.brand?.trimmingCharacters(in: .whitespacesAndNewlines) })
            
            for brand in allBrands {
                //      let products = self.products.filter { ($0.brand ?? "").trimmingCharacters(in: .whitespacesAndNewlines) == brand }
                rows.append(ProductRow(title: brand.capitalized, products: products))
            }
            productRow = rows
            
            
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
    
    
    private func  newReleaseSection( product: Product) -> some View {
        SpotifyNewReleaseCell(
            ImageName: product.firstImage,
            headline: product.brand,
            subheadline: product.category,
            title: product.title,
            subtitle: product.description) {
                
            } onPlayPressed: {
                
            }
    }
    
    
    private var listRows: some View {
        
        ForEach(productRow) { row in
            VStack(spacing: 8) {
                
                Text(row.title)
                    .font(.title)
                    .fontWeight(.semibold)
                    .foregroundStyle(.spotifyWhite)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal , 16)
                
                ScrollView(.horizontal){
                    HStack(alignment: .top, spacing: 16) {
                        ForEach(row.products) { product in
                            ImageTirleRowCell(
                                imageSize: 120,
                                imageName: product.firstImage,
                                title: product.title
                            )
                            .asButton(.press) {
                                  
                            }
                            
                        }
                        
                        
                    }
                    
                    .padding(.horizontal , 16)
                    
                }
                
                .scrollIndicators(.hidden)
                
            }
        }
    }
}
#Preview {
    SpotifyHomeView()
}

