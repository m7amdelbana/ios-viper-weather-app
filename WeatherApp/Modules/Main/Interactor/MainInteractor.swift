//
//  MainInteractor.swift
//  WeatherApp
//
//  Created by Mohamed Elbana on 3/30/20.
//  Copyright © 2020 Mohamed Elbana. All rights reserved.
//

import UIKit
    
class MainInteractor: MainInteractorInterface {
 
    weak var output: MainInteractorOutput?
    
    func getCitites() {
        CITIES.get { response in
            switch response {
            case let .onSuccess(cities):
                self.output?.didGitCities(cities)
                break
            case let .onFailure(error):
                self.output?.didFailedGitCities(error)
                break
            case .onCompleted:
                break
            }
        }
    }
}
