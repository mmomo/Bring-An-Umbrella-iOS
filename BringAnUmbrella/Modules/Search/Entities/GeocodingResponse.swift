//
//  GeocodingResponse.swift
//  BringAnUmbrella
//
//  Created by Cesar Venzor on 13/08/26.
//

struct GeocodingResponse: Decodable {
    struct Result: Decodable {
        let name: String
        let country: String?
        let latitude: Double
        let longitude: Double
    }
    let results: [Result]?
}
