//
//  VerticalListView.swift
//  MoviesApp
//
//  Created by Youssef Mostafa on 16/05/2026.
//

import SwiftUI
import SwiftData

struct VerticalListView: View {
    var titles:[Title]
    let canDelete: Bool
    @Environment(\.modelContext) var modelContext
    var body: some View {
        List(titles) {title in
            NavigationLink {
                TitleDetailsView(title: title)
            }label: {
                AsyncImage(url: URL(string: title.posterPath ?? "")){image in
                    HStack {
                        image.resizable().scaledToFit().clipShape(.rect(cornerRadius: 10)).padding(5)
                        Text(title.title ?? title.name ?? "").font(.system(size: 14)).bold()
                        
                    }
                }placeholder: {
                    ProgressView()
                }
                .frame(height: 150)
            }.swipeActions(edge: .trailing) {
                if canDelete {
                    Button{
                        modelContext.delete(title)
                        try? modelContext.save()
                    }label: {
                        Image(systemName: "trash").tint(.red)
                    }
                }
            }
                
            }
        
    }
}

#Preview {
    VerticalListView(titles:Title.previewTitles, canDelete: true)
}
