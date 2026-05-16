//
//  HomeView.swift
//  MoviesApp
//
//  Created by Youssef Mostafa on 09/05/2026.
//

import SwiftUI
import SwiftData

struct HomeView: View {
    let viewModel = ViewModel()
    @State private var titleDetailsPath = NavigationPath()
    @Environment(\.modelContext) var modelContext
    
    var body: some View {
        NavigationStack(path : $titleDetailsPath){
            GeometryReader { geo in
                ScrollView(.vertical) {
                    switch viewModel.homeStatus {
                    case .notStarted:
                        EmptyView()
                    case .fetching:
                        ProgressView().frame(width: geo.size.width,height: geo.size.height)
                    case .success:
                        LazyVStack{
                            AsyncImage(url: URL(string: viewModel.heroTitle.posterPath ?? "")){ image in
                                image.resizable().scaledToFit()
                            } placeholder: {
                                ProgressView()
                            }
                            .frame(width: geo.size.width,height: geo.size.height*0.85)
                            .overlay{
                                LinearGradient(stops: [Gradient.Stop(color: .clear, location: 0.8),Gradient.Stop(color: Color.black, location: 1)], startPoint: .top, endPoint: .bottom)
                            }
                            
                        }
                        HStack{
                            Button{
                                titleDetailsPath.append(viewModel.heroTitle)
                            }label: {
                                Text("Play").ghostButtonStyle()
                                
                            }
                            Button{
                                modelContext.insert(viewModel.heroTitle)
                                try? modelContext.save()
                            }label: {
                                Text("Download").ghostButtonStyle()
                            }
                        }
                        
                        HorizontalListView(header: "Trending Movies",titles:viewModel.trendingMovies){
                            title in
                            titleDetailsPath.append(title)
                        }
                        HorizontalListView(header: "Trending TV",titles:viewModel.trendingTVShows){
                            title in
                            titleDetailsPath.append(title)
                        }
                        
                        HorizontalListView(header: "Top Rates Movies",titles:viewModel.topRatedMovies){
                            title in
                            titleDetailsPath.append(title)
                        }
                        HorizontalListView(header: "Top Rated TV",titles:viewModel.topRatedTV) {
                            title in
                            titleDetailsPath.append(title)
                        }
                        
                            
                    case .failure(let error):
                        Text("error \(error.localizedDescription)")
                    }
                    
                    
                    
                }.task {
                    await viewModel.getTitles()
                }
                .navigationDestination(for: Title.self ){
                    title in
                    TitleDetailsView(title: title)
                }
            }
        }}
    }


#Preview {
    HomeView()
}
