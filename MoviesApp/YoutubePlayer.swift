//
//  YoutubePlayer.swift
//  MoviesApp
//
//  Created by Youssef Mostafa on 14/05/2026.
//

import SwiftUI
import WebKit

struct YoutubePlayer: UIViewRepresentable {
    
    let webView = WKWebView()
    let videoId : String
    let youtubeBaseUrl = APIConfig.shared?.youtubeBaseURL
    
    func makeUIView(context: Context) -> some UIView {
        webView
    }
    func updateUIView(_ uiView: UIViewType, context: Context) {
        guard let baseUrlString = youtubeBaseUrl,let baseUrl = URL(string:baseUrlString) else { return }
        let fullUrl = baseUrl.appendingPathComponent(videoId)
        webView.load(URLRequest(url: fullUrl))
    }
    
}
