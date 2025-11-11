//
//  NetworkService.swift
//  NetworkLayer
//
//  Created by Aleksandr Khristichenko on 30.10.2025.
//

import Foundation

final class NetworkService: NetworkServiceProtocol {
    
    private let session: URLSession
    private let configuration: NetworkConfiguration
    
    init(configuration: NetworkConfiguration = .default) {
        self.configuration = configuration
        
        let sessionConfiguration = URLSessionConfiguration.default
        sessionConfiguration.timeoutIntervalForRequest = configuration.timeoutInterval
        sessionConfiguration.timeoutIntervalForResource = configuration.timeoutInterval
        sessionConfiguration.httpAdditionalHeaders = configuration.headers
        self.session = URLSession(configuration: sessionConfiguration)
    }
    
    // Method that uses an endpoint and a base url
    func request<T: Codable>(endpoint: String,
                             method: HTTPMethod,
                             parameters: [String : Any]?,
                             customHeaders: [String : String]?) async throws -> T {
        guard let url = URL(string: configuration.baseURL + endpoint) else {
            throw NetworkError.invalidURL
        }
        
        return try await self.request(url: url,
                                      method: method,
                                      parameters: parameters,
                                      customHeaders: customHeaders)
    }
    
    // Method that uses a custom url
    func request<T: Codable>(url: URL,
                             method: HTTPMethod,
                             parameters: [String : Any]?,
                             customHeaders: [String : String]?) async throws -> T {
        
        var request = URLRequest(url: url)
        request.httpMethod = method.rawValue
        request.timeoutInterval = self.configuration.timeoutInterval
        
        customHeaders?.forEach { key, value in
            request.setValue(value, forHTTPHeaderField: key)
        }
        
        if let parameters = parameters {
            switch method {
            case .get:
                // For GET requests add parameters into URL
                if var urlComponents = URLComponents(url: url, resolvingAgainstBaseURL: false) {
                    urlComponents.queryItems = parameters.map({ key, value in
                        URLQueryItem(name: key, value: "\(value)")
                    })
                    request.url = urlComponents.url
                }
            default:
                // For other method add parameters into request body
                request.httpBody = try? JSONSerialization.data(withJSONObject: parameters)
            }
        }
        
        return try await performRequest(request)
    }
    
    // Method for sending a request
    private func performRequest<T: Codable>(_ request: URLRequest) async throws -> T {
        do {
            let (data, response) = try await session.data(for: request)
            
            guard let httpResponse = response as? HTTPURLResponse else {
                throw NetworkError.invalidResponse
            }
            
            guard (200...299).contains(httpResponse.statusCode) else {
                throw NetworkError.httpError(httpResponse.statusCode)
            }
            
            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .convertFromSnakeCase // if there is a snake case (snake_case) in API
            
            do {
                return try decoder.decode(T.self, from: data)
            } catch {
                throw NetworkError.decodingError(error)
            }
            
        } catch let error as URLError {
            if error.code == .timedOut {
                throw NetworkError.timeout
            } else {
                throw NetworkError.networkError(error)
            }
        } catch let error as NetworkError {
            throw error
        } catch {
            throw NetworkError.unknown
        }
    }
}
