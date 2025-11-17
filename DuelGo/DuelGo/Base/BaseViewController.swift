//
//  BaseViewController.swift
//  DuelGo
//
//  Created by Zhao on 2025/11/14.
//

import UIKit

class BaseViewController: UIViewController {
    
    let nebulousOverlay: UIView = {
        let overlay = UIView()
        overlay.backgroundColor = UIColor.black.withAlphaComponent(0.3)
        overlay.translatesAutoresizingMaskIntoConstraints = false
        return overlay
    }()
    
    let panoramicBackdrop: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(named: "pictureDuel")
        imageView.contentMode = .scaleAspectFill
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        configureBackground()
    }
    
    func configureBackground() {
        view.addSubview(panoramicBackdrop)
        view.addSubview(nebulousOverlay)
        
        NSLayoutConstraint.activate([
            panoramicBackdrop.topAnchor.constraint(equalTo: view.topAnchor),
            panoramicBackdrop.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            panoramicBackdrop.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            panoramicBackdrop.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            nebulousOverlay.topAnchor.constraint(equalTo: view.topAnchor),
            nebulousOverlay.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            nebulousOverlay.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            nebulousOverlay.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    func fabricateRetreatButton() -> UIButton {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        
        let configuration = UIImage.SymbolConfiguration(pointSize: 24, weight: .semibold)
        let chevronImage = UIImage(systemName: "chevron.left.circle.fill", withConfiguration: configuration)
        button.setImage(chevronImage, for: .normal)
        button.tintColor = .white
        
        button.backgroundColor = UIColor.systemIndigo.withAlphaComponent(0.8)
        button.layer.cornerRadius = 22
        button.layer.shadowColor = UIColor.black.cgColor
        button.layer.shadowOffset = CGSize(width: 0, height: 2)
        button.layer.shadowRadius = 4
        button.layer.shadowOpacity = 0.3
        
        button.widthAnchor.constraint(equalToConstant: 44).isActive = true
        button.heightAnchor.constraint(equalToConstant: 44).isActive = true
        
        return button
    }
}

