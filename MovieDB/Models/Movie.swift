//
//  Movie.swift
//  MovieDB
//
//  Created by user on 19/01/26.
//

import Foundation

struct Movie: Identifiable, Decodable, Hashable {
    let id: Int
    let title: String
    let overview: String
    let posterPath: String?
    let voteAverage: Double

    enum CodingKeys: String, CodingKey {
        case id
        case title
        case overview
        case posterPath = "poster_path"
        case voteAverage = "vote_average"
    }
}

extension Movie {
    var posterURL: URL? {
        guard let posterPath else { return nil }
        return URL(
            string: "\(MovieDBConstants.imageBaseURL)/w500\(posterPath)"
        )
    }
    
    static let dummyList: [Movie] = [
            Movie(
                id: 550,
                title: "Fight Club",
                overview: "A ticking-time-bomb insomniac and a slippery soap salesman channel primal male aggression into a shocking new form of therapy.",
                posterPath: "/pB8BM7pdSp6B6Ih7QZ4DrQ3PmJK.jpg",
                voteAverage: 8.4
            ),
            Movie(
                id: 157336,
                title: "Interstellar",
                overview: "A team of explorers travel through a wormhole in space in an attempt to ensure humanity's survival.",
                posterPath: "/gEU2QniE6E77NI6lCU6MxlNBvIx.jpg",
                voteAverage: 8.6
            ),
            Movie(
                id: 299534,
                title: "Avengers: Endgame",
                overview: "After the devastating events of Avengers: Infinity War, the universe is in ruins. With the help of remaining allies, the Avengers assemble once more.",
                posterPath: "/or06FN3Dka5tukK1e9sl16pB3iy.jpg",
                voteAverage: 8.3
            )
        ]
}

