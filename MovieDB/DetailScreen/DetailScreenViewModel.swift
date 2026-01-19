//
//  DetailScreenViewModel.swift
//  MovieDB
//
//  Created by user on 19/01/26.
//

import SwiftUI
import Combine

@MainActor
final class DetailScreenViewModel: ObservableObject {

    @Published var movie: Movie?
    @Published var trailerKey: String?
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let movieId: Int
    private let service: MovieService

    init(
        movieId: Int,
        service: MovieService = MovieService()
    ) {
        self.movieId = movieId
        self.service = service
    }

    func load() async {
        isLoading = true
        errorMessage = nil

        do {
            async let movieDetail = service.fetchMovieDetail(id: movieId)
            async let videos = service.fetchMovieVideos(movieId: movieId)

            self.movie = try await movieDetail

            let fetchedVideos = try await videos

            self.trailerKey = fetchedVideos.first {
                $0.site == "YouTube" && $0.type == "Trailer"
            }?.key

        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }
}
