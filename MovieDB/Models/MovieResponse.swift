//
//  MovieResponse.swift
//  MovieDB
//
//  Created by user on 19/01/26.
//

import Foundation

struct MovieResponse: Decodable {
    let results: [Movie]
}
