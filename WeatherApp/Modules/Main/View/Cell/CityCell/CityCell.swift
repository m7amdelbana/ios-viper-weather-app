//
//  CityCell.swift
//  WeatherApp
//
//  Created by Mohamed Elbana on 3/30/20.
//  Copyright © 2020 Mohamed Elbana. All rights reserved.
//

import UIKit

class CityCell: UITableViewCell {
    
    @IBOutlet weak var imgStatus: UIImageView!
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var lblStatus: UILabel!
    @IBOutlet weak var lblRainPercentage: UILabel!
    @IBOutlet weak var lblDegree: UILabel!
    @IBOutlet weak var lblDegreeRange: UILabel!
    
    func configure(_ city: City) {
        imgStatus.image = UIImage(named: city.icon)
        lblName.text = city.name
        lblStatus.text = city.status
        lblRainPercentage.text = "Chance of rain: \(city.rainPercentage)%"
        lblDegree.text = "\(city.degree)°"
        lblDegreeRange.text = city.degreeRange
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
}
