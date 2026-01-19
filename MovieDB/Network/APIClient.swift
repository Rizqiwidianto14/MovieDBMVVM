//
//  APIClient.swift
//  MovieDB
//
//  Created by user on 19/01/26.
//

import Foundation

final class APIClient {

    func request<T: Decodable>(_ url: URL) async throws -> T {

        let request = URLRequest(url: url)

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse,
              200..<300 ~= httpResponse.statusCode else {
            throw NetworkError.invalidResponse
        }

        do {
            return try JSONDecoder().decode(T.self, from: data)
        } catch {
            throw NetworkError.decodingFailed
        }
    }
}
