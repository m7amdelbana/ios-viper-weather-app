//
//  SplashController.swift
//  WeatherApp
//
//  Created by Mohamed Elbana on 3/30/20.
//  Copyright © 2020 Mohamed Elbana. All rights reserved.
//

import UIKit

class SplashController: UIViewController {
    
    var presenter: SplashPresenterInterface!

    override func viewDidLoad() {
        super.viewDidLoad()
        presenter.viewDidLoad()
    }
}

extension SplashController: SplashView {
    
}

