//
//  WeatherDetailInteractor.swift
//  BringAnUmbrella
//
//  Created by Cesar Venzor on 11/08/26.
//

import Foundation

final class WeatherDetailInteractor: WeatherDetailInteractorProtocol {
    private let apiClient: APIClientProtocol
    
    init(apiClient: APIClientProtocol) {
        self.apiClient = apiClient
    }
    
    func fetchWeather(for city: City) async throws -> WeatherSnapshot {
        let endpoint = Endpoint(path: "v1/forecast", queryItems: [
            URLQueryItem(name: "latitude", value: String(city.latitude)),
            URLQueryItem(name: "longitude", value: String(city.longitude)),
            URLQueryItem(name: "current_weather", value: "true"),
            URLQueryItem(name: "daily", value: "temperature_2m_max,temperature_2m_min,weathercode"),
            URLQueryItem(name: "timezone", value: "auto")
        ])
        
        let response: ForecastResponse = try await apiClient.request(endpoint)
        
        let daily = response.daily.time.indices.map { index in
            WeatherSnapshot.DailyForecast(
                date: response.daily.time[index],
                maxTemperature: response.daily.temperature2mMax[index],
                minTemperature: response.daily.temperature2mMin[index],
                weatherCode: response.daily.weathercode[index])
        }
        
        return WeatherSnapshot(
            currentTemperature: response.currentWeather.temperature,
            currentWeatherCode: response.currentWeather.weathercode,
            daily: daily)
    }
    
    
}
