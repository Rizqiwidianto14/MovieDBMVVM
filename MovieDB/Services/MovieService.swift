//
//  MovieService.swift
//  MovieDB
//
//  Created by user on 19/01/26.
//

import Foundation

final class MovieService {

    private let apiClient = APIClient()

    private func makeURL(path: String) -> URL? {
        var components = URLComponents(
            string: MovieDBConstants.baseURL + path
        )
        components?.queryItems = [
            URLQueryItem(name: "api_key", value: MovieDBConstants.apiKey)
        ]
        return components?.url
    }

    func fetchNowPlaying() async throws -> [Movie] {
        guard let url = makeURL(path: "/movie/now_playing") else {
            throw NetworkError.invalidURL
        }
        let response: MovieResponse = try await apiClient.request(url)
        return response.results
    }

    func fetchPopular() async throws -> [Movie] {
        guard let url = makeURL(path: "/movie/popular") else {
            throw NetworkError.invalidURL
        }
        let response: MovieResponse = try await apiClient.request(url)
        return response.results
    }

    func fetchTopRated() async throws -> [Movie] {
        guard let url = makeURL(path: "/movie/top_rated") else {
            throw NetworkError.invalidURL
        }
        let response: MovieResponse = try await apiClient.request(url)
        return response.results
    }

    func fetchUpcoming() async throws -> [Movie] {
        guard let url = makeURL(path: "/movie/upcoming") else {
            throw NetworkError.invalidURL
        }
        let response: MovieResponse = try await apiClient.request(url)
        return response.results
    }
    
    func fetchMovieDetail(id: Int) async throws -> Movie {
          guard let url = makeURL(path: "/movie/\(id)") else {
              throw NetworkError.invalidURL
          }
          return try await apiClient.request(url)
      }
    
    func fetchMovieVideos(movieId: Int) async throws -> [MovieVideo] {
        guard let url = makeURL(path: "/movie/\(movieId)/videos") else {
            throw NetworkError.invalidURL
        }
        let response: MovieVideoResponse = try await apiClient.request(url)
        return response.results
    }

}
