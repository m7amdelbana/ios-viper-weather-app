//
//  AppDelegate.swift
//  WeatherApp
//
//  Created by Mohamed Elbana on 3/30/20.
//  Copyright © 2020 Mohamed Elbana. All rights reserved.
//

import UIKit

@UIApplicationMain
class AppDelegate: UIResponder, UIApplicationDelegate {
    
    var window: UIWindow?
    
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        presentRootScreen()
        return true
    }
    
    fileprivate func presentRootScreen() {
        window = UIWindow(frame: UIScreen.main.bounds)
        RootRouter().presentRootScreen(in: window!, vc: SplashRouter.assembleModule())
    }
}

