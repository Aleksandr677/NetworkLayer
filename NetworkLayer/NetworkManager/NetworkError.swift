//
//  NetworkError.swift
//  NetworkLayer
//
//  Created by Aleksandr Khristichenko on 30.10.2025.
//

import Foundation

enum NetworkError: Error, LocalizedError {
    case invalidURL
    case invalidResponse
    case httpError(Int)
    case decodingError(Error)
    case timeout
    case networkError(Error)
    case unknown
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Wrong URL. Please check the URL and try again."
        case .invalidResponse:
            return "Invalid response from the server."
        case .httpError(let code):
            return "HTTP error: \(code). Please try again."
        case .decodingError(let error):
            return "Decoding error: \(error.localizedDescription). Please try again."
        case .timeout:
            return "The request timed out. Please try again."
        case .networkError(let error):
            return "Network error: \(error.localizedDescription). Please try again."
        case .unknown:
            return "Unknown error. Please try again."
        }
    }
}
