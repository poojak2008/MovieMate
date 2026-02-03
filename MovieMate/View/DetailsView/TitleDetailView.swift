//
//  TitleDetailView.swift
//  BlossomMovie
//
//  Created by PoojaKamble on 30/1/26.
//

import SwiftUI

struct TitleDetailView: View {
    @Environment(\.dismiss) var dismiss
    let title: Title
    
    @Environment(\.modelContext) var modelContext
    
    var titleName: String {
        (title.name ?? title.title) ?? ""
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {

                // 🎬 POSTER IMAGE
                if let posterPath = title.posterPath,
                   let url = URL(string: posterPath) {
                    
                    AsyncImage(url: url) { image in
                        image
                            .resizable()
                            .scaledToFit()
                            .cornerRadius(12)
                    } placeholder: {
                        ProgressView()
                            .frame(height: 250)
                    }
                }

                // 🎥 TITLE
                Text(titleName)
                    .font(.title2)
                    .bold()

                // 📝 OVERVIEW
                Text(title.overview ?? "No description available")
                    .foregroundColor(.secondary)

                // ⬇️ SAVE BUTTON
                HStack {
                    Spacer()
                    
                    Button {
                        let saveTitle = title
                        saveTitle.title = titleName
                        modelContext.insert(saveTitle)
                        try? modelContext.save()
                        dismiss()
                    } label: {
                        Text(Constants.downloadString)
                            .ghostButton()
                    }
                    
                    Spacer()
                }
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    TitleDetailView(title: Title.previewTitles[0])
}
