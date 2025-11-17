//
//  MahjongTileView.swift
//  DuelGo
//
//  Created by Zhao on 2025/11/14.
//

import UIKit

class MahjongTileView: UIView {
    
    let tile: MahjongTile
    var isConcealed: Bool = false {
        didSet {
            updateVisualization()
        }
    }
    
    let imageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFit
        iv.translatesAutoresizingMaskIntoConstraints = false
        iv.layer.cornerRadius = 8
        iv.clipsToBounds = true
        return iv
    }()
    
    let concealmentView: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor.systemTeal.withAlphaComponent(0.9)
        view.layer.cornerRadius = 8
        view.layer.borderWidth = 2
        view.layer.borderColor = UIColor.white.cgColor
        view.translatesAutoresizingMaskIntoConstraints = false
        view.isHidden = true
        return view
    }()
    
    init(tile: MahjongTile, frame: CGRect = .zero) {
        self.tile = tile
        super.init(frame: frame)
        configureVisualization()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configureVisualization() {
        backgroundColor = .clear
        layer.cornerRadius = 8
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOffset = CGSize(width: 0, height: 2)
        layer.shadowRadius = 4
        layer.shadowOpacity = 0.3
        
        addSubview(imageView)
        addSubview(concealmentView)
        
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: topAnchor),
            imageView.leadingAnchor.constraint(equalTo: leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: trailingAnchor),
            imageView.bottomAnchor.constraint(equalTo: bottomAnchor),
            
            concealmentView.topAnchor.constraint(equalTo: topAnchor),
            concealmentView.leadingAnchor.constraint(equalTo: leadingAnchor),
            concealmentView.trailingAnchor.constraint(equalTo: trailingAnchor),
            concealmentView.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
        
        imageView.image = tile.portraitImage
    }
    
    func updateVisualization() {
        if isConcealed {
            concealmentView.isHidden = false
            UIView.transition(with: self, duration: 0.3, options: .transitionFlipFromRight, animations: {
                self.imageView.alpha = 0
            })
        } else {
            UIView.transition(with: self, duration: 0.3, options: .transitionFlipFromLeft, animations: {
                self.imageView.alpha = 1
            }) { _ in
                self.concealmentView.isHidden = true
            }
        }
    }
}

