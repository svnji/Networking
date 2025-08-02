//
//  DefultAPIConfiguration.swift
//  NetworkingEx
//
//  Created by Daddy on 02/08/2025.
//

import Foundation

struct DefultAPIConfiguration: APIConfiguration {
    
    var baseURL: URL
    var defaultHeaders: [String : String]
    var timeoutInterval: TimeInterval
    
    init(baseURL: URL, defaultHeaders: [String : String], timeoutInterval: TimeInterval) {
        self.baseURL = baseURL
        self.defaultHeaders = defaultHeaders
        self.timeoutInterval = timeoutInterval
    }
}

enum NetworkError: Error, LocalizedError {
    case urlSessionError(Error)
    case invalidURL
    case decodingError(Error)
    case timeOut
    case unkonwn
    
    var errorDescription: String? {
        switch self {
        case .urlSessionError(let error):
            return error.localizedDescription
        case .invalidURL:
            return "invalidURL"
        case .decodingError(let error):
            return "Failed to parse respons \(error.localizedDescription)"
        case .timeOut:
            return "Request timeout"
        case .unkonwn:
            return "Something went wrong"
        }
    }
}

protocol APIEndPoint {
    var path: String { get }
    var httpMethod: HTTPMethod { get }
    var parameters: [String: Any]? { get }
    var headers: [String: String]? { get }
}

enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case delete = "DELETE"
}

protocol UserRepoProtocol {
    func fetchUsers() async throws -> [User]
    func fetchUserDetails(id: Int) async throws -> User
}

struct Product: Codable {
    let name: String
    let Price: Double
}

protocol CartRepoProtocol {
    func fetchProducts() async throws -> [Product]
}

class CartRepo: CartRepoProtocol {
    
    private var networkClint: NetworkClientProtocol
    
    init(networkClint: NetworkClientProtocol) {
        self.networkClint = networkClint
    }
    
    
    func fetchProducts() async throws -> [Product] {
        return try await networkClint.request(ProductAPI.getProducts, responseType: [Product].self)
    }
    
    
}

class UserRepo: UserRepoProtocol {
    
    private var networkClint: NetworkClientProtocol
    
    init(networkClint: NetworkClientProtocol) {
        self.networkClint = networkClint
    }
    
    
    func fetchUsers() async throws -> [User] {
        return try await networkClint.request(UserAPI.getUsers, responseType: [User].self)
    }
    
    func fetchUserDetails(id: Int) async throws -> User {
        return try await networkClint.request(UserAPI.getUserDetails(id: id), responseType: User.self)
    }
}
