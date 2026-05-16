//
//  UpcomingView.swift
//  MoviesApp
//
//  Created by Youssef Mostafa on 16/05/2026.
//

import SwiftUI

struct UpcomingView: View {
    let viewModel = ViewModel()
    
    var body: some View {
        NavigationStack {
            GeometryReader { geo in
                switch viewModel.upcomingStatus {
                case .notStarted:
                    EmptyView()
                case .fetching:
                    ProgressView().frame(width: geo.size.width,height: geo.size.height)
                case .success:
                    VerticalListView(titles: viewModel.upcomingMovies,canDelete:false)
                case .failure(let underlyingError):
                    Text(underlyingError.localizedDescription)
                }
            }
        }
    }
}

#Preview {
    UpcomingView()
}
