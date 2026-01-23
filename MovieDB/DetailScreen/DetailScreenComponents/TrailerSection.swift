//
//  TrailerSection.swift
//  MovieDB
//
//  Created by user on 19/01/26.
//

import SwiftUI

struct TrailerSection: View {

    let posterURL: URL?
    let trailerKey: String?

    @Environment(\.openURL) private var openURL

    var body: some View {
        ZStack {
            AsyncImage(url: posterURL) { image in
                image.resizable().scaledToFill()
            } placeholder: {
                Color.gray.opacity(0.3)
            }
            Button {
                if let key = trailerKey {
                    openURL(URL(string: YoutubeConstant.baseURL + "\(key)")!)
                }
            } label: {
                Image(systemName: "play.circle.fill")
                    .font(.system(size: 64))
                    .foregroundColor(.white)
            }
        }
        .frame(height: 220)
        .clipped()
    }
}

#Preview {
    TrailerSection(posterURL: Movie.dummyList.first?.posterURL, trailerKey: "SUXWAEX2jlg")
}
