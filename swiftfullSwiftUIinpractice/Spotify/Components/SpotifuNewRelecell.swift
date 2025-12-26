//
//  SpotifuNewRelecell.swift
//  swiftfullSwiftUIinpractice
//
//  Created by Akmal on 26/12/25.
//

import SwiftUI

struct SpotifuNewRelecell: View {
    var ImageName: String = Constants.randomImage
    var headline : String? = "new release from"
    var subheadline: String? = "some Artist"
    var title: String? = "new release from"
    var subtitle: String? = "new release from"
    
    var body: some View{
        Text("hello ")
    }
}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        SpotifuNewRelecell()
    }
}
