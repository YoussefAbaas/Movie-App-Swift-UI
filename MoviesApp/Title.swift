//
//  Title.swift
//  MoviesApp
//
//  Created by Youssef Mostafa on 09/05/2026.
//

import SwiftData

struct TMDPAPIObject:Decodable{
    var results:[Title] = []
}

@Model
class Title:Decodable,Identifiable,Hashable {
    @Attribute(.unique) var id:Int?
    var title:String?
    var name:String?
    var overview:String?
    var posterPath:String?
    
    init(id: Int? = nil, title: String? = nil, name: String? = nil, overview: String? = nil, posterPath: String? = nil) {
        self.id = id
        self.title = title
        self.name = name
        self.overview = overview
        self.posterPath = posterPath
    }
    
    enum CodingKeys:CodingKey {
        case id
        case title
        case name
        case overview
        case posterPath
    }
    
    required init(from decoder: any Decoder ) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decodeIfPresent(Int.self, forKey: .id)
        title = try container.decodeIfPresent(String.self, forKey: .title)
        name = try container.decodeIfPresent(String.self, forKey: .name)
        overview = try container.decodeIfPresent(String.self, forKey: .overview)
        posterPath = try container.decodeIfPresent(String.self, forKey: .posterPath)


        
        
        
        
    }
    
    static var previewTitles = [Title(id: 1, title: "Movie 1", name: "Movie 1", overview: "Movie 1", posterPath: Constants.testTitleUrl),Title(id: 1, title: "Movie 1", name: "Movie 1", overview: "Movie 1", posterPath: Constants.testTitleUrl),Title(id: 1, title: "Movie 1", name: "Movie 1", overview: "Movie 1", posterPath: Constants.testTitleUrl)]
}
