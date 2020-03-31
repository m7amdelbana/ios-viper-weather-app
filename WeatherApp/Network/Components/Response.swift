//
//  Response.swift
//  WeatherApp
//
//  Created by Mohamed Elbana on 3/30/20.
//  Copyright © 2020 Mohamed Elbana. All rights reserved.
//

import Foundation

enum Response<T> {
    
    case onSuccess(T)
    case onFailure(APIError)
    case onCompleted
}
