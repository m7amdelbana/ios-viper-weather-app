//
//  UIView+Extensions.swift
//  WeatherApp
//
//  Created by Mohamed Elbana on 3/30/20.
//  Copyright © 2020 Mohamed Elbana. All rights reserved.
//

import UIKit

extension UIView {
    
    @IBInspectable var cornerRadius: CGFloat {
        get { return layer.cornerRadius }
        set {
            if newValue >= 0 {
                layer.cornerRadius = newValue
                clipsToBounds = newValue > 0
            }
        }
    }
}
