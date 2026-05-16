//
//  TitleDetailsView.swift
//  MoviesApp
//
//  Created by Youssef Mostafa on 14/05/2026.
//

import SwiftUI
import SwiftData

struct TitleDetailsView: View {
    @Environment(\.dismiss) var dismiss
    let title:Title
    var titleName: String{
        return title.name ?? title.title ?? ""
    }
    let viewModel = ViewModel()
    @Environment(\.modelContext) var modelContext
    var body: some View {
        GeometryReader{geo in
            switch viewModel.videoIdStatus {
            case .notStarted:
                EmptyView()
            case .fetching:
                ProgressView().frame(width: geo.size.width,height: geo.size.height)
            case .success:
                ScrollView {
                    LazyVStack(alignment:.leading){
                        YoutubePlayer(videoId: "p1234959").aspectRatio(1.3,contentMode:.fit)
                        AsyncImage(url: URL(string: title.posterPath ?? "")) {
                            image in
                            image.resizable().scaledToFit()
                            
                        } placeholder: {
                            ProgressView()
                        }.frame(width: geo.size.width,height: geo.size.height*0.85)
                        
                        Text(title.name ?? title.title ?? "").bold().font(.title2).padding(5).padding(.top,-20)
                        
                        Text (title.overview ?? "").padding(5)
                        
                        HStack{
                            Spacer()
                            
                            Button {
                                let saveTitle = title
                                saveTitle.title = titleName
                                modelContext.insert(saveTitle)
                                try? modelContext.save()
                                dismiss()
                                
                            }label: {
                                Text("Download").ghostButtonStyle()
                            }
                            
                            Spacer()
                        }
                        
                        
                        
                    }
                    
                }.task {
                    await viewModel.getVideoId(for: titleName)
                }
            case .failure(let underlyingError):
                Text(underlyingError.localizedDescription)
            }
            
            
        }
    }
}

#Preview {
    TitleDetailsView(title:Title.previewTitles[0])
}
