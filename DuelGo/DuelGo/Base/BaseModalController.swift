//
//  BaseModalController.swift
//  DuelGo
//
//  Created by Zhao on 2025/11/14.
//

import UIKit

class BaseModalController: BaseViewController {
    
    let sanctuaryContainer: UIView = {
        let container = UIView()
        container.backgroundColor = UIColor.white.withAlphaComponent(0.95)
        container.layer.cornerRadius = 20
        container.layer.shadowColor = UIColor.black.cgColor
        container.layer.shadowOffset = CGSize(width: 0, height: 5)
        container.layer.shadowRadius = 15
        container.layer.shadowOpacity = 0.3
        container.translatesAutoresizingMaskIntoConstraints = false
        return container
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureSanctuary()
    }
    
    func configureSanctuary() {
        view.addSubview(sanctuaryContainer)
        
        let horizontalPadding: CGFloat = UIDevice.current.userInterfaceIdiom == .pad ? 100 : 20
        let verticalPadding: CGFloat = UIDevice.current.userInterfaceIdiom == .pad ? 80 : 60
        
        NSLayoutConstraint.activate([
            sanctuaryContainer.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            sanctuaryContainer.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: horizontalPadding),
            sanctuaryContainer.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -horizontalPadding),
            sanctuaryContainer.topAnchor.constraint(greaterThanOrEqualTo: view.safeAreaLayoutGuide.topAnchor, constant: verticalPadding),
            sanctuaryContainer.bottomAnchor.constraint(lessThanOrEqualTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -verticalPadding)
        ])
    }
}

