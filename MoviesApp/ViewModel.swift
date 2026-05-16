//
//  ViewModel.swift
//  MoviesApp
//
//  Created by Youssef Mostafa on 09/05/2026.
//

import Foundation

@Observable
class ViewModel {
    enum FetchStatus {
        case notStarted
        case fetching
        case success
        case failure(underlyingError: Error)
        
        
    }
    
    private(set) var homeStatus: FetchStatus = .notStarted
    private(set) var videoIdStatus: FetchStatus = .notStarted
    private(set) var upcomingStatus: FetchStatus = .notStarted
    
    private let dateFetcher=DataFetcher()
    
    var trendingMovies : [Title] = []
    var trendingTVShows : [Title] = []
    var topRatedTV : [Title] = []
    var topRatedMovies : [Title] = []
    var upcomingMovies : [Title] = []
    var heroTitle = Title.previewTitles[0]
    var videoId = ""
    
    
    func getTitles () async {
        homeStatus = .fetching
        if trendingMovies.isEmpty {
            do {
                async let tMovies = dateFetcher.fetchTitles(for:"movie",by:"trending")
                async let tTVShows =  dateFetcher.fetchTitles(for:"tv",by:"trending")
                async let tRTV =  dateFetcher.fetchTitles(for:"tv",by:"top_rated")
                async let tRMovies =  dateFetcher.fetchTitles(for:"movie",by:"top_rated")
                
                trendingMovies = try await tMovies
                trendingTVShows = try await tTVShows
                topRatedTV = try await tRTV
                topRatedMovies = try await tRMovies
                
                if let title = trendingMovies.randomElement() {
                    heroTitle = title
                }
                
                homeStatus = .success
            } catch {
                print(error)
                homeStatus = .failure(underlyingError: error)
            }
        }
        else {
            homeStatus = .success
        }
    }
    
    func getVideoId(for title:String) async {
        videoIdStatus = .fetching
        do {
            videoId = try await dateFetcher.fetchVideoId(for: title)
            videoIdStatus = .success
        } catch {
            print(error)
            videoIdStatus = .failure(underlyingError: error)
        }
        
        
    }
    
    func getUpcomingMovies () async {
        upcomingStatus = .fetching
        do {
            upcomingMovies = try await dateFetcher.fetchTitles(for: "movies", by: "upcoming")
            upcomingStatus = .success
        } catch {
            print(error)
            upcomingStatus = .failure(underlyingError: error)
        }
    }
    
    
}
