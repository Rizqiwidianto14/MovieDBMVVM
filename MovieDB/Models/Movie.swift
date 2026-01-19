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
            string: "\(MovieConstants.imageBaseURL)/w500\(posterPath)"
        )
    }
}

