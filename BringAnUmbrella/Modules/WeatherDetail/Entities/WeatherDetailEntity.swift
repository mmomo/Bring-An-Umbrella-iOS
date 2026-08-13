//
//  WeatherDetailEntity.swift
//  BringAnUmbrella
//
//  Created by Cesar Venzor on 11/08/26.
//

struct WeatherSnapshot: Equatable {
    struct DailyForecast: Equatable {
        let date: String
        let maxTemperature: Double
        let minTemperature: Double
        let weatherCode: Int
    }
    
    let currentTemperature: Double
    let currentWeatherCode: Int
    let daily: [DailyForecast]
}
