//
//  PosterView.swift
//  MovieMate
//
//  Created by pooja kamble on 01/02/26.
//


import SwiftUI

struct PosterView: View {
    let posterPath: String   // full TMDB image URL
    
    var body: some View {
        AsyncImage(url: URL(string: posterPath)) { image in
            image
                .resizable()
                .scaledToFit()
                .cornerRadius(12)
        } placeholder: {
            ZStack {
                Rectangle()
                    .fill(Color.gray.opacity(0.3))
                ProgressView()
            }
        }
        .frame(maxWidth: .infinity,maxHeight: 150)
    }
}
