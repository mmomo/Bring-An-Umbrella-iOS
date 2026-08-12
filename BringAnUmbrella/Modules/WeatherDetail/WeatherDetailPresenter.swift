//
//  WeatherDetailPresenter.swift
//  BringAnUmbrella
//
//  Created by Cesar Venzor on 11/08/26.
//

import Foundation

@MainActor
final class WeatherDetailPresenter: WeatherDetailPresenterProtocol {
    weak var view: WeatherDetailViewProtocol?
    private let city: City
    private let interactor: WeatherDetailInteractorProtocol
    private let router: WeatherDetailRouterProtocol
    
    init(city: City, interactor: WeatherDetailInteractorProtocol, router: WeatherDetailRouterProtocol) {
        self.city = city
        self.interactor = interactor
        self.router = router
    }
    
    
    func viewDidLoad() {
        Task {
            view?.setLoading(true)
            defer {
                view?.setLoading(false)
            }
            
            do {
                let snapshot = try await interactor.fetchWeather(for: city)
                view?.show(makeViewModel(from: snapshot))
            } catch {
                view?.showError("could not load the forecast")
            }
        }
    }
    
    private func makeViewModel(from snapshot: WeatherSnapshot) -> WeatherDetailViewModel {
        let current = Self.condition(for: snapshot.currentWeatherCode)
        return WeatherDetailViewModel(
            cityName: city.name,
            currentTemperature: "\(Int(snapshot.currentTemperature.rounded()))°",
            currentConditionText: current.text,
            currentSymbolName: current.symbol,
            dailyItems: snapshot.daily.map { day in
                let condition = Self.condition(for: day.weatherCode)
                return DailyForecastViewModel(
                    dayLabel: Self.dayLabel(from: day.date),
                    symbolName: condition.symbol,
                    highLow: "\(Int(day.maxTemperature.rounded()))° / \(Int(day.minTemperature.rounded()))°"
                )
            }
        )
    }
    
    // WMO Weather interpretation codes — see https://open-meteo.com/en/docs
    static func condition(for wmoCode: Int) -> (text: String, symbol: String) {
        switch wmoCode {
        case 0: return ("Clear sky", "sun.max")
        case 1, 2: return ("Partly cloudy", "cloud.sun")
        case 3: return ("Overcast", "cloud")
        case 45, 48: return ("Fog", "cloud.fog")
        case 51, 53, 55: return ("Drizzle", "cloud.drizzle")
        case 61, 63, 65: return ("Rain", "cloud.rain")
        case 71, 73, 75: return ("Snow", "cloud.snow")
        case 80, 81, 82: return ("Rain showers", "cloud.heavyrain")
        case 95, 96, 99: return ("Thunderstorm", "cloud.bolt.rain")
        default: return ("Unknown", "questionmark")
        }
    }
    
    static func dayLabel(from isoDate: String) -> String {
        let inFormatter = DateFormatter()
        inFormatter.dateFormat = "yyyy-MM-dd"
        guard let date = inFormatter.date(from: isoDate) else { return isoDate }
        let outFormatter = DateFormatter()
        outFormatter.dateFormat = "EEE"
        return outFormatter.string(from: date)
    }
    
}
