//
//  UIButton+Extension.swift
//  DuelGo
//
//  Created by Zhao on 2025/11/14.
//

import UIKit

extension UIButton {
    func applyArcanaStyle(title: String, fontSize: CGFloat = 20, backgroundColor: UIColor = .systemIndigo) {
        setTitle(title, for: .normal)
        setTitleColor(.white, for: .normal)
        titleLabel?.font = UIFont.boldSystemFont(ofSize: fontSize)
        self.backgroundColor = backgroundColor
        layer.cornerRadius = 15
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOffset = CGSize(width: 0, height: 4)
        layer.shadowRadius = 8
        layer.shadowOpacity = 0.3
        translatesAutoresizingMaskIntoConstraints = false
    }
    
    func applySecondaryStyle(title: String, fontSize: CGFloat = 18) {
        setTitle(title, for: .normal)
        setTitleColor(.systemIndigo, for: .normal)
        titleLabel?.font = UIFont.systemFont(ofSize: fontSize, weight: .semibold)
        backgroundColor = UIColor.white.withAlphaComponent(0.9)
        layer.cornerRadius = 12
        layer.borderWidth = 2
        layer.borderColor = UIColor.systemIndigo.cgColor
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOffset = CGSize(width: 0, height: 2)
        layer.shadowRadius = 4
        layer.shadowOpacity = 0.2
        translatesAutoresizingMaskIntoConstraints = false
    }
}

