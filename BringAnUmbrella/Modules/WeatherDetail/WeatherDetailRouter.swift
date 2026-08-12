//
//  WeatherDetailRouter.swift
//  BringAnUmbrella
//
//  Created by Cesar Venzor on 11/08/26.
//

import Foundation
import UIKit

final class WeatherDetailRouter: WeatherDetailRouterProtocol {
    static func makeModule(city: City) -> UIViewController {
        let apiClient = APIClient(baseURL: URL(string: "https://api.open-meteo.com/")!)
        let interactor = WeatherDetailInteractor(apiClient: apiClient)
        let router = WeatherDetailRouter()
        let presenter = WeatherDetailPresenter(city: city, interactor: interactor, router: router)
        let view = WeatherDetailViewController(presenter: presenter)
        presenter.view = view
        return view
    }
}
