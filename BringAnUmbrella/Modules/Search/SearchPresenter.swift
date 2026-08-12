//
//  SearchPresenter.swift
//  BringAnUmbrella
//
//  Created by Cesar Venzor on 08/08/26.
//

import UIKit

@MainActor
final class SearchPresenter: SearchPresenterProtocol {
    weak var view: SearchViewProtocol?
    private let interactor: SearchInteractorProtocol
    private let router: SearchRouterProtocol
    
    private var cities: [City] = []
    
    init(interactor: SearchInteractorProtocol, router: SearchRouterProtocol) {
        self.interactor = interactor
        self.router = router
    }
    
    func viewDidLoad() {
        // TODO
    }
    
    func search(query: String) {
        guard !query.isEmpty else { return }
        
        Task {
            view?.setLoading(true)
            
            defer {
                view?.setLoading(false)
            }
            
            do {
                cities = try await interactor.searchCities(query: query)
                view?.showResults(cities.map { city in
                    CityViewModel(name: city.name, subtitle: city.country)
                })
            } catch {
                view?.showError("Could not search cities, try again.")
            }
        }
    }
    
    func didSelectCity(at index: Int) {
        guard cities.indices.contains(index) else { return }
        router.navigateToWeatherDetail(for: cities[index])
    }
    
    
}
