//
//  CitiesRepository.swift
//  WeatherApp
//
//  Created by Mohamed Elbana on 3/30/20.
//  Copyright © 2020 Mohamed Elbana. All rights reserved.
//

import UIKit

let CITIES = CitiesRepository.shared

class CitiesRepository {
    
    static let shared = CitiesRepository()
    
    let cities: [City] = load("citiesData.json")
    
    func get(_ completion: @escaping (Response<[City]>) -> ()) {
        completion(.onSuccess(cities))
        completion(.onCompleted)
    }
    
    func find(_ cityId: String, _ completion: @escaping (Response<City>) -> ()) {
        let city = cities.filter{ $0.id == cityId }.first
        if city != nil {
            completion(.onSuccess(city!))
        } else {
            completion(.onFailure(APIError(code: 404, message: "Not found.", type: .known)))
        }
        completion(.onCompleted)
    }
}
