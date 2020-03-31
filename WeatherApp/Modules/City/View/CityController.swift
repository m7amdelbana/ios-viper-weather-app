//
//  CityView.swift
//  WeatherApp
//
//  Created by Mohamed Elbana on 3/30/20.
//  Copyright © 2020 Mohamed Elbana. All rights reserved.
//

import UIKit

class CityController: UIViewController {
    
    @IBOutlet weak var imgBackground: UIImageView!
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var lblCountry: UILabel!
    @IBOutlet weak var lblDate: UILabel!
    @IBOutlet weak var lblDegree: UILabel!
    @IBOutlet weak var lblDegreeRange: UILabel!
    @IBOutlet weak var imgStatus: UIImageView!
    @IBOutlet weak var lblStatus: UILabel!
    @IBOutlet weak var lblRainPercentage: UILabel!
    
    var presenter: CityPresenterInterface!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        presenter.viewDidLoad()
    }
    
    func setupView() {
        navigationItem.title = "City"
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        navigationController?.setNavigationBarHidden(false, animated: animated)
    }
    
    @IBAction func backAction(_ sender: Any) {
        presenter.didClickedBack()
    }
}

extension CityController: CityView {
    
    func showLoading() {
        LOADING.show()
    }
    
    func hideLoading() {
        LOADING.hide()
    }
    
    func fillData(_ city: City) {
        imgBackground.image = UIImage(named: city.image)
        imgStatus.image = UIImage(named: city.icon)
        lblName.text = city.name
        lblCountry.text = city.country
        lblDate.text = city.date
        lblDegree.text = "\(city.degree)°"
        lblDegreeRange.text = city.degreeRange
        lblStatus.text = city.status
        lblRainPercentage.text = "Chance of rain: \(city.rainPercentage)%"
    }
}
