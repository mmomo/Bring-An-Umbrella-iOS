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


struct ForecastResponse: Decodable {
    struct CurrentWeather: Decodable {
        let temperature: Double
        let weathercode: Int
    }
    struct Daily: Decodable {
        let time: [String]
        let temperature2mMax: [Double]
        let temperature2mMin: [Double]
        let weathercode: [Int]

        enum CodingKeys: String, CodingKey {
            case time
            case temperature2mMax = "temperature_2m_max"
            case temperature2mMin = "temperature_2m_min"
            case weathercode
        }
    }
    let currentWeather: CurrentWeather
    let daily: Daily

    enum CodingKeys: String, CodingKey {
        case currentWeather = "current_weather"
        case daily
    }
}
