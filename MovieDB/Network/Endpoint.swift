//
//  Endpoint.swift
//  MovieDB
//
//  Created by user on 19/01/26.
//

import Foundation

enum MovieEndpoint {
    case nowPlaying
    case popular
    case topRated
    case upcoming
}

extension MovieEndpoint {

    var path: String {
        switch self {
        case .nowPlaying:
            return "/movie/now_playing"
        case .popular:
            return "/movie/popular"
        case .topRated:
            return "/movie/top_rated"
        case .upcoming:
            return "/movie/upcoming"
        }
    }

    var url: URL? {
        var components = URLComponents(
            string: MovieDBConstants.baseURL + path
        )
        components?.queryItems = [
            URLQueryItem(name: "api_key", value: MovieDBConstants.apiKey)
        ]
        return components?.url
    }
}


