//
//  SearchInteractor.swift
//  BringAnUmbrella
//
//  Created by Cesar Venzor on 08/08/26.
//

import Foundation

final class SearchInteractor: SearchInteractorProtocol {
    private let apiClient: APIClientProtocol
    
    init(apiClient: APIClientProtocol) {
        self.apiClient = apiClient
    }
    
    func searchCities(query: String) async throws -> [City] {
        let endpoint = Endpoint(path: "v1/search", queryItems: [
            URLQueryItem(name: "name", value: query),
            URLQueryItem(name: "count", value: "10")
        ])
        
        let response: GeocodingResponse = try await apiClient.request(endpoint)
        return (response.results ?? []).map {
            City(name: $0.name,
                 country: $0.country ?? "",
                 latitude: $0.latitude,
                 longitude: $0.longitude)
        }
    }
    
    
}
