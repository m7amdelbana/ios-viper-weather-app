//
//  MainContract.swift
//  WeatherApp
//
//  Created by Mohamed Elbana on 3/30/20.
//  Copyright © 2020 Mohamed Elbana. All rights reserved.
//

import UIKit

protocol MainView: class {
    var presenter: MainPresenterInterface! { get set }
    
    func setupTableView()
    func reloadData()
    func showLoading()
    func hideLoading()
}
    
protocol MainPresenterInterface: class {
    var view: MainView? { get set }
    var router: MainRouterInterface! { get set }
    var interactor: MainInteractorInterface! { get set }
    var cities: [City] { get set }
    
    func viewDidLoad()
    func getCitites()
    func didSelectCity(_ cityId: String)
}
    
protocol MainInteractorInterface: class {
    var output: MainInteractorOutput? { get set }
    
    func getCitites()
}
    
protocol MainInteractorOutput: class {
    
    func didGitCities(_ cities: [City])
    func didFailedGitCities(_ error: APIError)
}
    
protocol MainRouterInterface: class {
    var viewController: UIViewController? { get set }
    
    func presentCity(_ cityId: String)

    static func assembleModule() -> UIViewController
}
