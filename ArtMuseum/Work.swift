//
//  Work.swift
//  ArtMuseum
//
//  Created by student on 2025/10/28.
//

import SwiftUI

struct Work: View {
    let imageName: String
    let title: String
    let author: String
    
    var body: some View {
        Image(imageName)
            .resizable()
            .scaledToFit()
            .frame(width: 300, height: 400)
        Text("title")
        Text("author")
    }
}

#Preview {
    Work(imageName: "art01", title: "Two Sisters (On the Terrace)", author: "1881, Pierre-Auguste Renoir")
}
