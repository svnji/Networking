//
//  User.swift
//  NetworkingEx
//
//  Created by Daddy on 02/08/2025.
//

import Foundation

struct User: Codable, Identifiable {
    let id: Int
    let name: String
    let email: String
    let username: String
    let phone: String?
    let website: String
}
