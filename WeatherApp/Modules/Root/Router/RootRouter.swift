//
//  RootRouter.swift
//  WeatherApp
//
//  Created by Mohamed Elbana on 3/30/20.
//  Copyright © 2020 Mohamed Elbana. All rights reserved.
//

import UIKit

class RootRouter: RootRouterInterface {
    
    func presentRootScreen(in window: UIWindow, vc: UIViewController) {
        window.makeKeyAndVisible()
        window.rootViewController = vc
    }
}
