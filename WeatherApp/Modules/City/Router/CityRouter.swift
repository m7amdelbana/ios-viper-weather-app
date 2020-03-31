//
//  CityRouter.swift
//  WeatherApp
//
//  Created by Mohamed Elbana on 3/0/2020.
//  Copyright © 2020 Mohamed Elbana. All rights reserved.
//

import UIKit

class CityRouter: CityRouterInterface {
    
    weak var viewController: UIViewController?
    
    func popViewController() {
        viewController?.navigationController?.popViewController(animated: true)
    }
    
    static func assembleModule(_ cityId: String) -> UIViewController {
        let view: CityController = UIStoryboard(name: "City", bundle: nil).instantiateViewController(withIdentifier: "CityController") as! CityController
            
        let presenter = CityPresenter()
        let interactor = CityInteractor()
        let router = CityRouter()
        
        presenter.cityId = cityId
            
        view.presenter = presenter
        presenter.view = view
        presenter.interactor = interactor
        presenter.router = router
        interactor.output = presenter
        router.viewController = view
        return view
    }
}
