//
//  DetailScreenView.swift
//  MovieDB
//
//  Created by user on 18/01/26.
//

import SwiftUI

struct DetailScreenView: View {

    let movieId: Int
    @StateObject private var viewModel: DetailScreenViewModel

    init(movieId: Int) {
        self.movieId = movieId
        _viewModel = StateObject(
            wrappedValue: DetailScreenViewModel(movieId: movieId, service: MovieService())
        )
    }

    var body: some View {
        ScrollView {
            content
        }
        .background(Color.black)
        .foregroundColor(.white)
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await viewModel.load()
        }
    }

    @ViewBuilder
    private var content: some View {

        if viewModel.isLoading {
            loadingView

        } else if let error = viewModel.errorMessage {
            errorView(error)

        } else if let movie = viewModel.movie {
            movieContent(movie)

        } else {
            EmptyView()
        }
    }

    private func movieContent(_ movie: Movie) -> some View {
        VStack(alignment: .leading, spacing: 20) {
            if let trailerKey = viewModel.trailerKey {
                TrailerSection(
                    posterURL: movie.posterURL,
                    trailerKey: viewModel.trailerKey
                )
                    .frame(height: 220)
                    .cornerRadius(12)
            } else {
                AsyncImage(url: movie.posterURL) { image in
                    image
                        .resizable()
                        .scaledToFill()
                } placeholder: {
                    Color.gray.opacity(0.3)
                }
                .frame(height: 220)
                .clipped()
            }

            VStack(alignment: .leading, spacing: 12) {

                Text(movie.title)
                    .font(.title.bold())

                HStack(spacing: 6) {
                    Image(systemName: "star.fill")
                        .foregroundColor(.yellow)

                    Text(String(format: "%.1f", movie.voteAverage))
                        .fontWeight(.medium)
                }

                Text(movie.overview)
                    .font(.body)
                    .foregroundColor(.white.opacity(0.85))
            }
            .padding(.horizontal)
        }
        .padding(.bottom, 24)
    }

    // MARK: - Loading

    private var loadingView: some View {
        VStack(spacing: 16) {
            ProgressView()
                .progressViewStyle(.circular)
            Text("Loading...")
                .foregroundColor(.white.opacity(0.7))
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(.top, 80)
    }

    // MARK: - Error

    private func errorView(_ message: String) -> some View {
        VStack(spacing: 12) {
            Image(systemName: "exclamationmark.triangle")
                .font(.largeTitle)
                .foregroundColor(.red)

            Text(message)
                .multilineTextAlignment(.center)
                .foregroundColor(.white.opacity(0.8))
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(.top, 80)
    }
}

#Preview {
    DetailScreenView(movieId: Movie.dummyList.first?.id ?? 0)
}

