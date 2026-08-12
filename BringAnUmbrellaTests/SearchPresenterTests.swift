//
//  SearchPresenterTests.swift
//  BringAnUmbrella
//
//  Created by Cesar Venzor on 11/08/26.
//

import XCTest
@testable import BringAnUmbrella

final class CitySearchPresenterTests: XCTestCase {
    private var interactorSpy: SearchInteractorSpy!
    private var routerSpy: SearchRouterSpy!
    private var viewSpy: SearchViewSpy!
    private var sut: SearchPresenter!

    @MainActor
    override func setUp() {
        super.setUp()
        interactorSpy = SearchInteractorSpy()
        routerSpy = SearchRouterSpy()
        viewSpy = SearchViewSpy()
        sut = SearchPresenter(interactor: interactorSpy, router: routerSpy)
        sut.view = viewSpy
    }
    
    override func tearDown() {
        interactorSpy = nil
        routerSpy = nil
        viewSpy = nil
        sut = nil
        super.tearDown()
    }

    @MainActor
    func test_search_withEmptyQuery_clearsResultsWithoutCallingInteractor() {
        sut.search(query: "")
        
        XCTAssertEqual(interactorSpy.searchCitiesCallCount, 0)
        XCTAssertEqual(viewSpy.shownResults?.count, 0)
    }
    
    @MainActor
    func test_search_withResults_showsMappedViewModels() async {
        interactorSpy.citiesToReturn = [
            City(name: "Chihuahua", country: "Mexico", latitude: 28.6, longitude: -106.0)
        ]
        
        sut.search(query: "Chihuahua")
        
        XCTAssertEqual(interactorSpy.lastQuery, "Chihuahua")
        XCTAssertEqual(viewSpy.shownResults?.first?.name, "Chihuahua")
        XCTAssertEqual(viewSpy.shownResults?.first?.subtitle, "Mexico")
    }
    
    @MainActor
    func test_search_whenInteractorThrows_showsError() async {
        interactorSpy.errorToThrow = NetworkError.badResponse(statusCode: 500)
        
        sut.search(query: "Chihuahua")
        
        XCTAssertEqual(viewSpy.shownError, "Couldn't search cities. Try again.")
        XCTAssertNil(viewSpy.shownResults)
    }
    
    @MainActor
    func test_search_togglesLoadingAroundTheRequest() async {
        interactorSpy.citiesToReturn = []
        
        sut.search(query: "Chihuahua")
        
        XCTAssertEqual(viewSpy.loadingStates, [true, false])
    }
    
    @MainActor
    func test_didSelectCity_tellsRouterToNavigate() async {
        interactorSpy.citiesToReturn = [
            City(name: "Chihuahua", country: "Mexico", latitude: 28.6, longitude: -106.0)
        ]
        sut.search(query: "Chihuahua")
        
        sut.didSelectCity(at: 0)
        
        XCTAssertEqual(routerSpy.navigateCallCount, 1)
        XCTAssertEqual(routerSpy.lastCity?.name, "Chihuahua")
    }
    
    func test_didSelectCity_withOutOfBoundsIndex_doesNothing() {
        sut.didSelectCity(at: 0)
        
        XCTAssertEqual(routerSpy.navigateCallCount, 0)
    }
    
}


final class SearchInteractorSpy: SearchInteractorProtocol {
    private(set) var searchCitiesCallCount = 0
    private(set) var lastQuery: String?
    var citiesToReturn: [City] = []
    var errorToThrow: Error?

    func searchCities(query: String) async throws -> [City] {
        searchCitiesCallCount += 1
        lastQuery = query
        if let errorToThrow { throw errorToThrow }
        return citiesToReturn
    }
}

final class SearchRouterSpy: SearchRouterProtocol {
    private(set) var navigateCallCount = 0
    private(set) var lastCity: City?

    func navigateToWeatherDetail(for city: City) {
        navigateCallCount += 1
        lastCity = city
    }
}

final class SearchViewSpy: SearchViewProtocol {
    private(set) var shownResults: [CityViewModel]?
    private(set) var shownError: String?
    private(set) var loadingStates: [Bool] = []

    func showResults(_ items: [CityViewModel]) {
        shownResults = items
    }

    func showError(_ message: String) {
        shownError = message
    }

    func setLoading(_ isLoading: Bool) {
        loadingStates.append(isLoading)
    }
}

