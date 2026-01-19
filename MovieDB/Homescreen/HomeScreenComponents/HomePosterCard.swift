//
//  HomePosterCard.swift
//  MovieDB
//
//  Created by user on 17/01/26.
//

import SwiftUI

struct HomePosterCard: View {
    let movie : Movie
    var body: some View {
        NavigationLink(value: movie.id) {
            AsyncImage(url: movie.posterURL, content: { image in
                image
                    .resizable()
                    .scaledToFill()
            }, placeholder: {
                Color.gray.opacity(0.3)
            })
            .frame(width: 120, height: 180)
            .cornerRadius(8)
            .clipped()
        }
        .buttonStyle(.plain)
    }
}

//#Preview {
//    HomePosterCard(movie: Movie(id: 872585, title: "Oppenheimer", overview: "The story of J. Robert Oppenheimer.", posterPath: "/8Gxv8gSFCU0XGDykEGv7zR1n2ua.jpg", backdropPath: "/fm6KqXpk3M2HVveHwCrBSSBaO0V.jpg", voteAverage: 8.3))
//}
