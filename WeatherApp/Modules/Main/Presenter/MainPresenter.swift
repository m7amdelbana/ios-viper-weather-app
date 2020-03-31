//
//  MainPresenter.swift
//  WeatherApp
//
//  Created by Mohamed Elbana on 3/30/20.
//  Copyright © 2020 Mohamed Elbana. All rights reserved.
//

import UIKit

class MainPresenter: MainPresenterInterface {
    
    weak var view: MainView?
    var router: MainRouterInterface!
    var interactor: MainInteractorInterface!
    
    var cities: [City] = [] {
        didSet {
            view?.reloadData()
        }
    }
    
    func viewDidLoad() {
        view?.setupTableView()
        view?.showLoading()
        getCitites()
    }
    
    func getCitites() {
        interactor.getCitites()
    }
    
    func didSelectCity(_ cityId: String) {
        router.presentCity(cityId)
    }
}
    
extension MainPresenter: MainInteractorOutput {
    
    func didGitCities(_ cities: [City]) {
        view?.hideLoading()
        self.cities = cities
    }
    
    func didFailedGitCities(_ error: APIError) {
        view?.hideLoading()
    }
}
