//
//  Errors.swift
//  MoviesApp
//
//  Created by Youssef Mostafa on 09/05/2026.
//

import Foundation

enum APIConfigError:Error,LocalizedError{
    case fileNotFound
    case dataLoadingFailed(underlyingError:Error)
    case decodingFailed(underlyingError:Error)
    
    var errorDescription: String? {
        switch self {
        case .fileNotFound:
            return "File not found"
        case .dataLoadingFailed(underlyingError: let error):
            return "Failed to load data with error: \(error.localizedDescription)"
        case .decodingFailed(underlyingError: let error):
            return "Failed to decode data with error: \(error.localizedDescription)"
        }
    }
    
}

enum NetworkError:Error,LocalizedError{
    case BadUrlResponse(UnderlyingError:Error)
    case MissingConfig
    case urlBuildFailed
    
    var errorDescription: String? {
        switch self {
        case .BadUrlResponse(UnderlyingError: let error):
            return "Bad URL Response with error: \(error.localizedDescription)"
        case .MissingConfig:
            return "Missing Configuration"
        case .urlBuildFailed:
            return "URL Building Failed"
        }
        
    }
}
