//
//  SearchContract.swift
//  BringAnUmbrella
//
//  Created by Cesar Venzor on 08/08/26.
//

import UIKit

protocol SearchViewProtocol: AnyObject {
    func showResults(_ items: [CityViewModel])
    func showError(_ message: String)
    func setLoading(_ isLoading: Bool)
}

protocol SearchPresenterProtocol: AnyObject {
    func viewDidLoad()
    func search(query: String)
    func didSelectCity(at index: Int)
}

protocol SearchInteractorProtocol: AnyObject {
    func searchCities(query: String) async throws -> [City]
}

protocol SearchRouterProtocol: AnyObject {
    func navigateToWeatherDetail(for city: City)
}
