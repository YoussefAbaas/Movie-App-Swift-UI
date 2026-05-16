//
//  Constants.swift
//  MoviesApp
//
//  Created by Youssef Mostafa on 09/05/2026.
//

import Foundation
import SwiftUI

struct Constants {
    static let HomeScreen = "Home"
    static let UpcomingScreen = "Upcoming"
    static let SearchScreen = "Search"
    static let DownloadScreen = "Download"
    static let homeIcon = "house"
    static let upcomingIcon = "play.circle"
    static let searchIcon = "magnifyingglass"
    static let downloadIcon = "arrow.2.circlepath.circle"
    static let testTitleUrl = "https://image.tmdb.org/t/p/w500/nnl6OWkyPpuMm595hmAxNW3rZFn.jpg"
        static let testTitleUrl2 = "https://image.tmdb.org/t/p/w500/d5iIlFn5s0ImszYzBPb8JPIfbXD.jpg"
        static let testTitleUrl3 = "https://image.tmdb.org/t/p/w500/qJ2tW6WMUDux911r6m7haRef0WH.jpg"
    
    static let posterUrlStart = "https://image.tmdb.org/t/p/w500"
    
    static func addPosterUrl(to titles: inout[Title]) {
        for index in  titles.indices {
            if let path = titles[index].posterPath {
                titles[index].posterPath = "\(posterUrlStart)\(path)"
            }
        }
    }
    
    
    
}

enum YoutubeUrlString : String {
    case trailer = "trailer"
    case queryShorten = "q"
    case space = " "
    case key = "key"
}

extension Text{
    func ghostButtonStyle() -> some View {
        self.frame(width: 100, height: 50).foregroundStyle(.black).bold().background{
            RoundedRectangle(cornerRadius: 20,style: .continuous).stroke(lineWidth: 5)
        }
    }
}

