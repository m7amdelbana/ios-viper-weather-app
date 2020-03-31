//
//  CityPresenter.swift
//  WeatherApp
//
//  Created by Mohamed Elbana on 3/30/20.
//  Copyright © 2020 Mohamed Elbana. All rights reserved.
//

import UIKit

class CityPresenter: CityPresenterInterface {
    
    weak var view: CityView?
    var router: CityRouterInterface!
    var interactor: CityInteractorInterface!
    
    var cityId: String!
    
    func viewDidLoad() {
        view?.showLoading()
        getCity(cityId)
    }
    
    func getCity(_ cityId: String) {
        interactor.getCity(cityId)
    }
    
    func didClickedBack() {
        router.popViewController()
    }
}
    
extension CityPresenter: CityInteractorOutput {
    
    func didGitCity(_ city: City) {
        view?.hideLoading()
        view?.fillData(city)
    }
    
    func didFailedGitCity(_ error: APIError) {
        view?.hideLoading()
        print("Error: \(error.message)")
    }
}
