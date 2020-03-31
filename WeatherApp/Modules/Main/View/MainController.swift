//
//  MainController.swift
//  WeatherApp
//
//  Created by Mohamed Elbana on 3/30/20.
//  Copyright © 2020 Mohamed Elbana. All rights reserved.
//

import UIKit

class MainController: UIViewController {
    
    @IBOutlet weak var tableView: UITableView!
    
    var presenter: MainPresenterInterface!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
        presenter.viewDidLoad()
    }
    
    func setupView() {
        navigationItem.title = "Weather App"
    }
}

extension MainController: MainView {

    func reloadData() {
        tableView.reloadData()
    }
    
    func showLoading() {
        LOADING.show()
    }
    
    func hideLoading() {
        LOADING.hide()
    }
}
