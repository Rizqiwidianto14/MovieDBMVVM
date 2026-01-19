//
//  HomeScreenViewModel.swift
//  MovieDB
//
//  Created by user on 19/01/26.
//

import SwiftUI
import Combine

@MainActor

final class HomeViewModel: ObservableObject {
    
    @Published var nowPlaying: [Movie] = []
    @Published var upcoming: [Movie] = []
    @Published var topRated: [Movie] = []
    @Published var popular: [Movie] = []
    
    private let service = MovieService()
    
    func load() async {
         async let nowPlaying = service.fetchNowPlaying()
         async let popular = service.fetchPopular()
         async let topRated = service.fetchTopRated()
         async let upcoming = service.fetchUpcoming()

         self.nowPlaying = (try? await nowPlaying) ?? []
         self.popular = (try? await popular) ?? []
         self.topRated = (try? await topRated) ?? []
         self.upcoming = (try? await upcoming) ?? []
    }
    
}
