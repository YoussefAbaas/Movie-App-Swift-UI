//
//  HorizontalListView.swift
//  MoviesApp
//
//  Created by Youssef Mostafa on 09/05/2026.
//

import SwiftUI

struct HorizontalListView: View {
    let header: String
    var titles : [Title]
    let onSelect : (Title) -> Void
    var body: some View {
        VStack(alignment: .leading){
            Text(header).font(.title)
            ScrollView(.horizontal){
                LazyHStack{
                    ForEach(titles){
                        title in
                        AsyncImage(url:URL(string:title.posterPath ?? "")){image in
                            image.resizable().scaledToFit().clipShape(RoundedRectangle(cornerRadius: 10))
                        }placeholder: {
                            ProgressView()
                        }
                        .frame(width: 150,height:200)
                        .onTapGesture {
                            onSelect(title)
                        }
                    }
                }
            }
            
        }.frame(height: 250).padding(10)
    }
}

#Preview {
    HorizontalListView(header: "Trending Movies", titles: Title.previewTitles){
        title in
        
    }
}
