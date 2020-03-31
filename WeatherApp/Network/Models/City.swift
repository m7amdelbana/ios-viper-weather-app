//
//  City.swift
//  WeatherApp
//
//  Created by Mohamed Elbana on 3/30/20.
//  Copyright © 2020 Mohamed Elbana. All rights reserved.
//

import Foundation

struct City: Codable {
    
    var id: String
    var name: String
    var status: String
    var icon: String
    var image: String
    var degree: Int
    var degreeRange: String
    var rainPercentage: Int
    var country: String
    var date: String
}

extension City {
    
    enum CodingKeys: String, CodingKey {
        
        case id
        case name
        case status
        case icon
        case image
        case degree
        case degreeRange
        case rainPercentage
        case country
        case date
    }
}
