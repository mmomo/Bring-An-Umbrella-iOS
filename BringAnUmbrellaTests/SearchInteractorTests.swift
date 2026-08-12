//
//  SearchInteractorTests.swift
//  BringAnUmbrellaTests
//
//  Created by Cesar Venzor on 08/08/26.
//

import XCTest
@testable import BringAnUmbrella

class SearchInteractorTests: XCTestCase {

    override func setUp() {
        super.setUp()
        
    }
    
    override func tearDown() {
        super.tearDown()
    }
    
    @MainActor
    func test_searchCity_mapsResponse() async throws {
        let stub = StubAPIClient()
        stub.stubbedData = Data("""
            { "results": [ { "name": "Chihuahua",
                            "country": "Mexico",
                            "latitude": 28.6,
                            "longitude": -106.0 } 
                        ] 
            }
            """.utf8)
        
        let sut = SearchInteractor(apiClient: stub)
        
        let cities = try await sut.searchCities(query: "Chihuahua")
        
        XCTAssertEqual(cities.first?.name, "Chihuahua")
        XCTAssertEqual(cities.first?.country, "Mexico")
    }

}

class StubAPIClient: APIClientProtocol {
    var stubbedData: Data?
    var stubbedError: Error?
    
    func request<T: Decodable>(_ endpoint: BringAnUmbrella.Endpoint) async throws -> T {
        if let stubbedError { throw stubbedError }
        
        guard let stubbedData else {
            fatalError("StubAPIClient: configure stubbedData before calling request")
        }
        
        return try JSONDecoder().decode(T.self, from: stubbedData)
    }
    
}
