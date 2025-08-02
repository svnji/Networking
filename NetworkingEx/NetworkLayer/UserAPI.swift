//
//  UserAPI.swift
//  NetworkingEx
//
//  Created by Daddy on 02/08/2025.
//

import Foundation

enum UserAPI: APIEndPoint {
    
    case getUsers
    case getUserDetails(id: Int)
    case createUser(user: User)
    case updateUser(id: Int)
    case deleteUser(id: Int)
    

    var path: String {
        switch self {
        case .getUsers:
            return "/Users"
        case .getUserDetails(let id):
            return "/UserDetails/\(id)"
        case .createUser:
            return "/Users"
        case .updateUser:
            return "/Users"
        case .deleteUser:
            return "/Users"
        }
    }
    
    var httpMethod: HTTPMethod {
        switch self {
        case .getUsers:
            return .get
        case .getUserDetails:
            return .get
        case .createUser:
            return .post
        case .updateUser:
            return .put
        case .deleteUser:
            return .delete
        }
    }
    
    var parameters: [String : Any]? {
        switch self {
        case .createUser(user: let user):
            return ["name" : user.name, "email": user.email]
        default :
            return nil
        }
        
    }
    
    var headers: [String : String]? {
        switch self {
        case .getUsers:
            return ["platform": "iOS"]
        default:
            return nil
        }
    }
    
}


enum ProductAPI: APIEndPoint {
    case getProducts
    
    var path: String {
        switch self {
        case .getProducts:
            return "/Products"
        }
    }
    
    var httpMethod: HTTPMethod {
        switch self {
        case .getProducts:
            return .get
        }
    }
    
    var parameters: [String : Any]?{
        switch self {
        case .getProducts:
            return nil
        }
    }
    var headers: [String : String]? {
        switch self {
        case .getProducts:
            return nil
        }
    }
}
