//
//  NetworkConfiguration.swift
//  NetworkLayer
//
//  Created by Aleksandr Khristichenko on 30.10.2025.
//

import Foundation

struct NetworkConfiguration {
    let baseURL: String
    let timeoutInterval: TimeInterval
    let headers: [String: String]
    
    init(baseURL: String,
         timeoutInterval: TimeInterval = 30.0,
         headers: [String : String] = [:]) {
        self.baseURL = baseURL
        self.timeoutInterval = timeoutInterval
        self.headers = headers
    }
    
    static let `default` = NetworkConfiguration(
        baseURL: "https://jsonplaceholder.typicode.com",
        timeoutInterval: 30.0,
        headers: [
            "Content-Type": "application/json",
            "Accept": "application/json"
        ]
    )
}
