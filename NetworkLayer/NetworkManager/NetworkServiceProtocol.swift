//
//  NetworkServiceProtocol.swift
//  NetworkLayer
//
//  Created by Aleksandr Khristichenko on 30.10.2025.
//

import Foundation

protocol NetworkServiceProtocol {
    func request<T: Codable>(endpoint: String,
                             method: HTTPMethod,
                             parameters: [String: Any]?,
                             customHeaders: [String: String]?) async throws -> T
    
    func request<T: Codable>(url: URL,
                             method: HTTPMethod,
                             parameters: [String: Any]?,
                             customHeaders: [String: String]?) async throws -> T
}
