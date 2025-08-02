//
//  User.swift
//  NetworkingEx
//
//  Created by Daddy on 02/08/2025.
//

import Foundation

struct APIResponse<T: Codable> : Codable {
    let data: T
    let message: String?
    let success: Bool?
    
    init(data: T, message: String? = nil, success: Bool? = nil) {
        self.data = data
        self.message = message
        self.success = success
        
    }
}
