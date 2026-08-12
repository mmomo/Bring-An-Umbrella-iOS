//
//  SearchEntity.swift
//  BringAnUmbrella
//
//  Created by Cesar Venzor on 08/08/26.
//

struct City: Equatable {
    let name: String
    let country: String
    let latitude: Double
    let longitude: Double
}

struct CityViewModel {
    let name: String
    let subtitle: String
}

struct GeocodingResponse: Decodable {
    struct Result: Decodable {
        let name: String
        let country: String?
        let latitude: Double
        let longitude: Double
    }
    let results: [Result]?
}
