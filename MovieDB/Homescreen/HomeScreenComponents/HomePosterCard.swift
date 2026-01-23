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

#Preview {
    HomePosterCard(movie: .dummyList[0])

}
