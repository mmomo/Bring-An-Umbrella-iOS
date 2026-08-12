//
//  SearchRouter.swift
//  BringAnUmbrella
//
//  Created by Cesar Venzor on 08/08/26.
//

import Foundation
import UIKit

final class SearchRouter: SearchRouterProtocol {
    weak var viewController: UIViewController?
    
    static func buildModule() -> UIViewController {
        let apiClient = APIClient(baseURL: URL(string: "https://geocoding-api.open-meteo.com/")!)
        let interactor = SearchInteractor(apiClient: apiClient)
        let router = SearchRouter()
        let presenter = SearchPresenter(interactor: interactor, router: router)
        let view = SearchViewController(presenter: presenter)
        presenter.view = view
        router.viewController = view
        
        return view
    }
    
    func navigateToWeatherDetail(for city: City) {
        guard let viewController else { return }
        let detailVC = WeatherDetailRouter.makeModule(city: city)
        viewController.navigationController?.pushViewController(detailVC, animated: true)
    }
}
