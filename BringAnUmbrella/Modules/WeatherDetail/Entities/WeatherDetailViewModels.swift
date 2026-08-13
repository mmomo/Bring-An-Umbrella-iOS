//
//  WeatherDetailViewModels.swift
//  BringAnUmbrella
//
//  Created by Cesar Venzor on 13/08/26.
//

struct WeatherDetailViewModel {
    let cityName: String
    let currentTemperature: String
    let currentConditionText: String
    let currentSymbolName: String
    let dailyItems: [DailyForecastViewModel]
}

struct DailyForecastViewModel {
    let dayLabel: String
    let symbolName: String
    let highLow: String
}
