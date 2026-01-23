//
//  MovieVideoResponse.swift
//  MovieDB
//
//  Created by user on 19/01/26.
//

import Foundation

struct MovieVideoResponse: Decodable {
    let results: [MovieVideo]
}
