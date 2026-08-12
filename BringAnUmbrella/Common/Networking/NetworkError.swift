//
//  NetworkError.swift
//  BringAnUmbrella
//
//  Created by Cesar Venzor on 08/08/26.
//

enum NetworkError: Error {
    case invalidURL
    case badResponse(statusCode: Int)
    case decodingFailed(Error)
}
