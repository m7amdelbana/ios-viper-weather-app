//
//  CityInteractor.swift
//  WeatherApp
//
//  Created by Mohamed Elbana on 3/0/2020.
//  Copyright © 2020 Mohamed Elbana. All rights reserved.
//

import UIKit
    
class CityInteractor: CityInteractorInterface {

    weak var output: CityInteractorOutput?
    
    func getCity(_ cityId: String) {
        CITIES.find(cityId) { response in
            switch response {
            case let .onSuccess(city):
                self.output?.didGitCity(city)
                break
            case let .onFailure(error):
                self.output?.didFailedGitCity(error)
                break
            case .onCompleted:
                break
            }
        }
    }
}
