//
//  CityContract.swift
//  WeatherApp
//
//  Created by Mohamed Elbana on 3/0/2020.
//  Copyright © 2020 Mohamed Elbana. All rights reserved.
//

import UIKit

protocol CityView: class {
    var presenter: CityPresenterInterface! { get set }
    
    func showLoading()
    func hideLoading()
    func fillData(_ city: City)
}
    
protocol CityPresenterInterface: class {
    var view: CityView? { get set }
    var router: CityRouterInterface! { get set }
    var interactor: CityInteractorInterface! { get set }
    var cityId: String! { get }
    
    func viewDidLoad()
    func getCity(_ cityId: String)
    func didClickedBack()
}
    
protocol CityInteractorInterface: class {
    var output: CityInteractorOutput? { get set }
    
    func getCity(_ cityId: String)
}
    
protocol CityInteractorOutput: class {
    
    func didGitCity(_ city: City)
    func didFailedGitCity(_ error: APIError)
}
    
protocol CityRouterInterface: class {
    var viewController: UIViewController? { get set }
    
    func popViewController()

    static func assembleModule(_ cityId: String) -> UIViewController
}
