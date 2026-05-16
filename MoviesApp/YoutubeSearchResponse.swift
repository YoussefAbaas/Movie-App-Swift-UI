//
//  YoutubeSearchResponse.swift
//  MoviesApp
//
//  Created by Youssef Mostafa on 14/05/2026.
//

import Foundation

struct YoutubeSearchResponse: Codable {
    let items:[ItemProperities]?
}

struct ItemProperities: Codable {
    let id: IdProperities?
}

struct IdProperities:Codable{
  let videoId:String?
}
