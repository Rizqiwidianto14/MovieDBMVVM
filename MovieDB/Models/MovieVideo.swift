//
//  MovieVideo.swift
//  MovieDB
//
//  Created by user on 19/01/26.
//

import Foundation

struct MovieVideo: Decodable, Hashable {
    let key: String
    let site: String
    let type: String
}
