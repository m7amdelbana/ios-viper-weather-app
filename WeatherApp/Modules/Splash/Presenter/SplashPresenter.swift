//
//  SplashPresenter.swift
//  WeatherApp
//
//  Created by Mohamed Elbana on 3/30/20.
//  Copyright © 2020 Mohamed Elbana. All rights reserved.
//

import UIKit

class SplashPresenter: SplashPresenterInterface {

    weak var view: SplashView?
    var interactor: SplashInteractorInteface!
    var router: SplashRouterInterface!
    var willRedirectToHome: Bool!
    
    func viewDidLoad() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            self.router.presentMain()
        }
    }
}

extension SplashPresenter: SplashInteractorOutput {

}


