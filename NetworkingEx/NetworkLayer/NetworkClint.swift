//
//  NetworkClint.swift
//  NetworkingEx
//
//  Created by Daddy on 02/08/2025.
//

import Foundation

protocol NetworkClientProtocol {
    func request<T: Codable>(_ endPoint: APIEndPoint, responseType: T.Type) async throws -> T
}

class NetworkClient: NetworkClientProtocol {
    
    private let urLSession: URLSession
    private let configuration: APIConfiguration
    
    init(urLSession: URLSession = .shared, configuration: APIConfiguration) {
        self.urLSession = urLSession
        self.configuration = configuration
    }
    
    func request<T>(_ endPoint: any APIEndPoint, responseType: T.Type) async throws -> T where T : Decodable, T : Encodable {
        
        guard let url = buildURL(for: endPoint) else {
            throw NetworkError.invalidURL
        }
        
        let request = try buildURLRequest(url: url, endPoint: endPoint)
        let (data, response) = try await urLSession.data(for: request)
        try validateResponse(response)
        return try decodeResponse(data: data, to: responseType)
    }
    
    private func buildURL(for endPoint: APIEndPoint) -> URL? {
        return configuration.baseURL.appendingPathComponent(endPoint.path)
    }
    
    private func buildURLRequest(url: URL, endPoint: APIEndPoint) throws -> URLRequest {
        var request = URLRequest(url: url)
        request.httpMethod = endPoint.httpMethod.rawValue
        request.timeoutInterval = configuration.timeoutInterval
        
        configuration.defaultHeaders.forEach { key, value in
            request.setValue(value, forHTTPHeaderField: key)
        }
        
        endPoint.headers?.forEach { key, value in
            request.setValue(value, forHTTPHeaderField: key)
        }
        
        if let pramters = endPoint.parameters, endPoint.httpMethod == .post {
            do {
                request.httpBody = try JSONSerialization.data(withJSONObject: pramters, options: [])
            } catch {
                throw NetworkError.unkonwn
            }
        }
        
        return request
    }
    
    private func validateResponse( _ response: URLResponse) throws {
        guard let httpResponse = response as? HTTPURLResponse else  {
            throw NetworkError.unkonwn
        }
        
        guard 200...299 ~= httpResponse.statusCode else {
            throw NetworkError.unkonwn
        }
    }
    
    private func decodeResponse<T: Codable>(data: Data, to type: T.Type) throws -> T {
        do {
            let decoder = JSONDecoder()
            return try decoder.decode(T.self, from: data)
        } catch {
            throw NetworkError.decodingError(error)
        }
    }
}
