//
//  Pagination.swift
//  NetworkLayer
//
//  Created by Aleksandr Khristichenko on 11.11.2025.
//

import Foundation

struct Pagination {
    let page: Int
    let limit: Int
    
    init(page: Int = 1, limit: Int = 15) {
        self.page = page
        self.limit = limit
    }
    
    func toQueryItems() -> [String: Any] {
        ["page": page, "limit": limit]
    }
    
    func nextPage() -> Pagination {
        Pagination(page: page + 1, limit: limit)
    }
}
