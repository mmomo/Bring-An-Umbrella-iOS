//
//  DetailContract.swift
//  BringAnUmbrella
//
//  Created by Cesar Venzor on 08/08/26.
//

import UIKit

protocol WeatherDetailViewProtocol: AnyObject {
    func show(_ viewModel: WeatherDetailViewModel)
    func showError(_ message: String)
    func setLoading(_ isLoading: Bool)
}

protocol WeatherDetailPresenterProtocol: AnyObject {
    func viewDidLoad()
}

protocol WeatherDetailInteractorProtocol: AnyObject {
    func fetchWeather(for city: City) async throws -> WeatherSnapshot
}

protocol WeatherDetailRouterProtocol: AnyObject {
}
