//
//  NetworkMgr.swift
//  Duck2
//
//  Created by Safa Karaca on 9.10.2024.
//

import Foundation
import Moya

// MARK: - Duck
struct Duck: Codable {
    let message: String
    let url: String
}

enum duckApi {
case getDuck
}

extension duckApi: TargetType {
    var baseURL: URL {
        return URL(string: "https://random-d.uk/api")!
    }
    
    var path: String {
        return "/random"
    }
    
    var method: Moya.Method {
        return .get
    }
    
    var task: Moya.Task {
        switch self {
        case .getDuck:
            return .requestPlain
        }
    }
    
    var headers: [String : String]? {
       return ["Content-Type": "application/json"]
    }
    
    
}

class NetworkManager {
   static let shared = NetworkManager()
    typealias Completion = (String)-> Void
    let provider = MoyaProvider<duckApi>()
    
    public func getDuck(completion: @escaping Completion) {
        provider.request(.getDuck) { result in
            switch result {
            case .success(let response):
                do {
                    let duckRespose = try JSONDecoder().decode(Duck.self, from: response.data)
                    completion(duckRespose.url)
                } catch {
                    completion("Decoding failed")
                }
                break
            case .failure(let error):
                completion(error.localizedDescription)
            }
        }
    }
}
