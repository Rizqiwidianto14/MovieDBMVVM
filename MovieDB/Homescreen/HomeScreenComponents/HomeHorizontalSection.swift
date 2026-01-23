//
//  HomeHorizontalSection.swift
//  MovieDB
//
//  Created by user on 17/01/26.
//

import SwiftUI

struct HomeHorizontalSection: View {
    let title: String
    let movies: [Movie]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.title3)
                .foregroundColor(.white)
                .fontWeight(.bold)
                .padding(.horizontal)
            ScrollView(.horizontal, showsIndicators: false) {
                LazyHStack(spacing: 12) {
                    ForEach(movies) { movie in
                        HomePosterCard(movie: movie)
                    }
                }
                .padding(.horizontal)
            }
            
        }
       
    }
    
}

#Preview {
    HomeHorizontalSection(title: "Anything Movie", movies: Movie.dummyList)
}
