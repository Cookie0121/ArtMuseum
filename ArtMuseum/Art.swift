//
//  Art.swift
//  ArtMuseum
//
//  Created by student on 2025/10/28.
//

import SwiftUI

struct Art: View {
    //ページ
    @State private var page: Int = 1
    
    var body: some View {
        ZStack {
            Color.black
                .edgesIgnoringSafeArea(.all)
            VStack {
                Text("サガミ美術館へようこそ")
                    .font(.largeTitle)
                    .foregroundStyle(
                        .linearGradient(
                            colors: [.blue, .yellow],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                switch page{
                case 1:
                    Work(imageName: "art01", title: "Two Sisters (On the Terrace)", author: "1881, Pierre-Auguste Renoir")
                case 2:
                    Work(imageName: "art02", title: "The Poet’s Garden", author: "1888, Vincent van Goghr")
                case 3:
                    Work(imageName: "art03", title: "Water Lilies", author: "1906, Claude Monet")
                default:
                    Work(imageName: "art04", title: "The Scream", author: "1895, Edvard Munch")
                }
                HStack {
                    Spacer()
                    Button("もどる", systemImage: "arrowshape.backward.circle.fill") {
                        withAnimation{
                            page -= 1
                            if page <= 0{
                                page = 4
                            }
                            print(page)
                        }
                    }
                    .font(.system(size: 30))
                    .foregroundStyle(.green)
                    Spacer()
                    Button("つぎへ", systemImage: "arrowshape.backward.circle.fill") {
                        withAnimation{
                            page += 1
                            if page >= 5 {
                                page = 1
                            }
                            print(page)
                        }
                    }
                    Spacer()
                }
                .labelStyle(.iconOnly)
                .padding()
            }
        }
    }
}

#Preview {
    Art()
}
