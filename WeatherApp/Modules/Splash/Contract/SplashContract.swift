//
//  SplashContract.swift
//  WeatherApp
//
//  Created by Mohamed Elbana on 3/30/20.
//  Copyright © 2020 Mohamed Elbana. All rights reserved.
//

import UIKit

protocol SplashView: class {
    var presenter: SplashPresenterInterface! { get set }
}

protocol SplashPresenterInterface: class {
    var view: SplashView? { get set }
    var interactor: SplashInteractorInteface! { get set }
    var router: SplashRouterInterface! { get set }
    
    func viewDidLoad()
}

protocol SplashInteractorInteface: class {
        
    var output: SplashInteractorOutput! { get set }
}

protocol SplashInteractorOutput: class {

}

protocol SplashRouterInterface: class {
    
    var viewController: UIViewController? { get set }
    
    func presentMain()
    
    static func assembleModule() -> UIViewController
}

