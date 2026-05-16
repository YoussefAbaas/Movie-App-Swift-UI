//
//  ContentView.swift
//  MoviesApp
//
//  Created by Youssef Mostafa on 09/05/2026.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView{
            Tab(Constants.HomeScreen,systemImage:Constants.homeIcon){
                HomeView()
            }
            Tab(Constants.UpcomingScreen,systemImage:Constants.upcomingIcon){
                UpcomingView()
            }
            Tab(Constants.SearchScreen,systemImage:Constants.searchIcon){
                SearchView()
            }
            Tab(Constants.DownloadScreen,systemImage:Constants.downloadIcon){
                DownloadView()
            }
            
            
            
        }
    }
}

#Preview {
    ContentView()
}
