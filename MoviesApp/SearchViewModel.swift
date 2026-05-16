//
//  SearchViewModel.swift
//  MoviesApp
//
//  Created by Youssef Mostafa on 16/05/2026.
//

import Foundation

@Observable

class SearchViewModel{
    private(set) var errorMsg:String?
    private(set) var searchTitles:[Title] = []
    private let dataFetcher = DataFetcher()
    
    func getSearchTitles(by media:String,for title:String) async {
        do {
            errorMsg = nil
            if title.isEmpty {
                searchTitles = try await dataFetcher.fetchTitles(for: media, by: "trending")
            }
            else {
                searchTitles = try await dataFetcher.fetchTitles(for: media, by: "search" , with: title )
            }
        }
        catch{
            print(error)
            errorMsg = error.localizedDescription
        }
    }
}
