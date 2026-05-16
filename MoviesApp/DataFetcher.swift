//
//  DataFetcher.swift
//  MoviesApp
//
//  Created by Youssef Mostafa on 09/05/2026.
//

import Foundation

struct DataFetcher{
    
    
    
    let tmdbBaseUrl = APIConfig.shared?.tmdbBaseURL
    let tmdbAPIkey = APIConfig.shared?.tmdbAPIKey
    let youtubeSearchUrl = APIConfig.shared?.youtubeSearchURL
    let youtubeAPIKey = APIConfig.shared?.youtubeAPIKey
    
    func fetchTitles(for media:String,by type:String,with title:String? = nil ) async throws -> [Title] {
        
        
        let fetchTitlesUrl = try buildUrl(media: media, type: type,searchPhrase: title)
        
        guard let fetchTitlesUrl else {
            throw NetworkError.urlBuildFailed
        }
        
        print(fetchTitlesUrl)
        
       
        var titles = try await fetchAndDecode(url:fetchTitlesUrl,type:TMDPAPIObject.self).results
        
        Constants.addPosterUrl(to: &titles)
        
        return titles
        
        
    }
    
    private func buildUrl(media:String,type:String,searchPhrase:String? = nil) throws -> URL?{
        guard let baseUrl = tmdbBaseUrl, let apiKey = tmdbAPIkey else {
            throw NetworkError.MissingConfig
        }
        var path:String
        
        if type == "trending"{
            path = "3/\(type)/\(media)/day"
        }
        
        else if type == "top_rated" || (type == "upcoming") {
            path = "3/\(media)/\(type)"
        }
        
        else if type == "search"{
            path = "3/\(media)/\(type)"
        }
        
        else {
            throw NetworkError.urlBuildFailed
        }
        
        var urlQueryItems = [URLQueryItem(name: "api_key", value: apiKey)]
        
        if let searchPhrase {
            urlQueryItems.append(URLQueryItem(name: "query", value: searchPhrase))
        }
        
        guard let url = URL(string: baseUrl)?.appending(path:path).appending(queryItems: urlQueryItems)
        else {
            throw NetworkError.urlBuildFailed
        }
        
        return url
        
    }
    
    func fetchAndDecode<T:Decodable>(url:URL ,type:T.Type) async throws -> T{
        
        let (data,urlResponse)=try await URLSession.shared.data(from: url)
        
        guard let response = urlResponse as? HTTPURLResponse , response.statusCode == 200 else {
            throw NetworkError.BadUrlResponse(UnderlyingError: NSError(domain: "Data Fetcher", code: (urlResponse as! HTTPURLResponse).statusCode, userInfo: [NSLocalizedDescriptionKey:"Invalid Http Response"]))
        }
        
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        return try decoder.decode(type, from: data)
        
    }
    
    func fetchVideoId(for title:String) async throws -> String {
        guard let baseSearchUrl = youtubeSearchUrl, let searchAPIKey=youtubeAPIKey else {
            throw NetworkError.MissingConfig
        }
        let trailerSearch = title + YoutubeUrlString.space.rawValue + YoutubeUrlString.trailer.rawValue
        guard let fetchVideoUrl = URL(string:baseSearchUrl)?.appending(queryItems: [URLQueryItem(name:YoutubeUrlString.queryShorten.rawValue,value:trailerSearch),URLQueryItem(name:YoutubeUrlString.key.rawValue,value:searchAPIKey)])
        else {
            throw NetworkError.urlBuildFailed
        }
    
        return try await fetchAndDecode(url: fetchVideoUrl, type: YoutubeSearchResponse.self).items?.first?.id?.videoId ?? ""
    }
    
}
