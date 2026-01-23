//
//  HomeScreenView.swift
//  MovieDB
//
//  Created by user on 17/01/26.
//

import SwiftUI

struct HomeScreenView: View {
    @StateObject private var viewModel = HomeViewModel()

    var body: some View {
        NavigationStack {
            ZStack(alignment: .top) {

                LinearGradient(
                    colors: [
                        Color.red.opacity(0.95),
                        Color.black
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 16) {

                        VStack(alignment: .leading, spacing: 6) {
                            Text("🍜 Movie")
                                .font(.largeTitle)
                                .bold()
                                .frame(maxWidth: .infinity, alignment: .leading)

                            Text("Your Favorite Movies On The Go")
                                .opacity(0.85)
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                        .foregroundColor(.white)
                        .padding(.leading)

                        HomeHorizontalSection(
                            title: CategorizeConstants.nowPlaying,
                            movies: viewModel.nowPlaying
                        )

                        HomeHorizontalSection(
                            title: CategorizeConstants.popular,
                            movies: viewModel.popular
                        )
                        
                        HomeHorizontalSection(
                            title: CategorizeConstants.topRated,
                            movies: viewModel.topRated
                        )
                        
                        HomeHorizontalSection(
                            title: CategorizeConstants.upcoming,
                            movies: viewModel.upcoming
                        )
                    }
                    .padding(.top, 56)
                }
                .task {
                    await viewModel.load()
                }
                .navigationDestination(for: Int.self) { movieId in
                    DetailScreenView(movieId: movieId)
                }

                
            }
            
        }
    }
}


#Preview {
    HomeScreenView()
}
