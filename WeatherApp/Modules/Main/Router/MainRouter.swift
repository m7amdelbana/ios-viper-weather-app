//
//  MainRouter.swift
//  WeatherApp
//
//  Created by Mohamed Elbana on 3/30/20.
//  Copyright © 2020 Mohamed Elbana. All rights reserved.
//

import UIKit

class MainRouter: MainRouterInterface {

    weak var viewController: UIViewController?
    
    func presentCity(_ cityId: String) {
        let vc = CityRouter.assembleModule(cityId)
        viewController?.navigationController?.pushViewController(vc, animated: true)
    }
    
    static func assembleModule() -> UIViewController {
        let view: MainController = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "MainController") as! MainController
            
        let presenter = MainPresenter()
        let interactor = MainInteractor()
        let router = MainRouter()
            
        view.presenter = presenter
        presenter.view = view
        presenter.interactor = interactor
        presenter.router = router
        interactor.output = presenter
        router.viewController = view
        
        let navigation = NavController(rootViewController: view)
        return navigation
    }
}
