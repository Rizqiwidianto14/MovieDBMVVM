//
//  NetworkError.swift
//  MovieDB
//
//  Created by user on 19/01/26.
//

import Foundation

enum NetworkError: Error {
    case invalidURL
    case invalidResponse
    case decodingFailed
}
