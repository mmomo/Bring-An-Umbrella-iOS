//
//  WeatherDetailPresenterTests.swift
//  BringAnUmbrella
//
//  Created by Cesar Venzor on 11/08/26.
//

import XCTest
@testable import BringAnUmbrella

class WeatherDetailPresenterTests: XCTestCase {
    
    override func setUp() {
        super.setUp()
        
    }
    
    override func tearDown() {
        super.tearDown()
    }
    
    @MainActor
    func test_condition_mapsKnownWMOCodes () async throws {
        XCTAssertEqual(WeatherDetailPresenter.condition(for: 0).text, "Clear sky")
        XCTAssertEqual(WeatherDetailPresenter.condition(for: 61).text, "Rain")
        XCTAssertEqual(WeatherDetailPresenter.condition(for: 999).text, "Unknown")
    }
    
}
