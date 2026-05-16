//
//  SearchView.swift
//  MoviesApp
//
//  Created by Youssef Mostafa on 16/05/2026.
//

import SwiftUI

struct SearchView: View {
    @State private var searchByMovies = true
    @State private var searchText = ""
    private let searchViewModel = SearchViewModel()
    @State private var navigationPath = NavigationPath()
    var body: some View {
        NavigationStack(path:$navigationPath) {
            ScrollView{
                if let errorMsg = searchViewModel.errorMsg
                {
                    Text(errorMsg).foregroundStyle(.red).padding().background(.ultraThinMaterial).clipShape(.rect(cornerRadius: 10))
                }
                LazyVGrid(columns: [GridItem(),GridItem(),GridItem()]){
                    ForEach(searchViewModel.searchTitles) { title in
                        AsyncImage(url: URL(string: title.posterPath ?? "")){
                            image in
                            image.resizable().scaledToFit().clipShape(.rect(cornerRadius: 10))
                        }placeholder: {
                            ProgressView()
                        }
                        .frame(width: 120,height: 200)
                        .onTapGesture {
                            navigationPath.append(title)
                        }
                    }
                }
            }.navigationTitle(searchByMovies ? "Movie Search" : "TV Search" ).toolbar{
                ToolbarItem(placement: .topBarTrailing){
                    Button{
                        searchByMovies.toggle()
                        Task {
                            await searchViewModel.getSearchTitles(by: searchByMovies ? "movie" : "tv", for: searchText)
                        }
                    }label: {
                        Image(systemName: searchByMovies ? "movieclapper":"tv")
                    }
                }
            }.searchable(text: $searchText, prompt: "Search for movies or tv shows")
                .task(id: searchText){
                    try? await Task.sleep(for: .milliseconds(50))
                    if(Task.isCancelled) {return }
                    await searchViewModel.getSearchTitles(by: searchByMovies ? "movie" : "tv", for: searchText)
                }
                .navigationDestination(for: Title.self) { title in
                    TitleDetailsView(title:title)
                }
        }
    }
}

#Preview {
    SearchView()
}
