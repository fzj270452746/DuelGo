//
//  EludicationViewController.swift
//  DuelGo
//
//  Created by Zhao on 2025/11/14.
//

import UIKit

class EludicationViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // 背景
        let backgroundImage = UIImageView(frame: view.bounds)
        backgroundImage.image = UIImage(named: "pictureDuel")
        backgroundImage.contentMode = .scaleAspectFill
        view.addSubview(backgroundImage)
        
        let overlay = UIView(frame: view.bounds)
        overlay.backgroundColor = UIColor.black.withAlphaComponent(0.3)
        view.addSubview(overlay)
        
        // 计算容器大小
        let padding: CGFloat = 30
        let containerWidth = view.bounds.width - padding * 2
        let buttonHeight: CGFloat = 50
        let containerHeight = view.bounds.height - 200
        let containerY: CGFloat = 80
        let buttonY = containerY + containerHeight + 30
        
        // 白色容器
        let container = UIView(frame: CGRect(x: padding, y: containerY, width: containerWidth, height: containerHeight))
        container.backgroundColor = UIColor.white.withAlphaComponent(0.95)
        container.layer.cornerRadius = 20
        container.layer.shadowColor = UIColor.black.cgColor
        container.layer.shadowOffset = CGSize(width: 0, height: 5)
        container.layer.shadowRadius = 15
        container.layer.shadowOpacity = 0.3
        view.addSubview(container)
        
        // 标题
        let titleLabel = UILabel(frame: CGRect(x: 20, y: 25, width: containerWidth - 40, height: 40))
        titleLabel.text = "How to Play"
        titleLabel.font = UIFont.boldSystemFont(ofSize: 28)
        titleLabel.textColor = .systemIndigo
        titleLabel.textAlignment = .center
        container.addSubview(titleLabel)
        
        // ScrollView - 填充标题下方到容器底部
        let scrollY: CGFloat = 75
        let scrollHeight = containerHeight - scrollY - 20
        let scrollView = UIScrollView(frame: CGRect(x: 20, y: scrollY, width: containerWidth - 40, height: scrollHeight))
        scrollView.backgroundColor = .clear
        scrollView.showsVerticalScrollIndicator = true
        container.addSubview(scrollView)
        
        // Got It按钮 - 容器外部下方
        let button = UIButton(frame: CGRect(x: (view.bounds.width - 150) / 2, y: buttonY, width: 150, height: buttonHeight))
        button.setTitle("Got It!", for: .normal)
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = UIColor.systemIndigo
        button.layer.cornerRadius = 15
        button.layer.shadowColor = UIColor.black.cgColor
        button.layer.shadowOffset = CGSize(width: 0, height: 4)
        button.layer.shadowRadius = 8
        button.layer.shadowOpacity = 0.3
        button.addTarget(self, action: #selector(dismissTapped), for: .touchUpInside)
        view.addSubview(button)
        
        // 添加内容
        addContent(to: scrollView, width: scrollView.bounds.width)
    }
    
    func addContent(to scrollView: UIScrollView, width: CGFloat) {
        let instructions = [
            ("🏁 Game Objective", "Earn as many points as possible by matching tiles! The game continues endlessly - try to get the highest score!"),
            ("🎴 Setup", "Each player starts with 9 random mahjong tiles. At the beginning, you'll have 3 seconds to memorize your tiles before they are hidden."),
            ("♾️ Endless Game", "This is an endless game! When you play a tile, a new one is automatically added to your hand. Keep playing as long as you want!"),
            ("🔄 How to Play", "1. The opponent plays a tile first\n2. Then it's your turn - tap any of your hidden tiles\n3. A new tile automatically appears\n4. Both tiles go to the central arena\n5. Players continue taking turns"),
            ("✨ Matching Rules", "When you play a tile that matches a tile in the arena, you capture all tiles between them plus both matching tiles!\n\nExample: A-B-C-D in arena, you play B → capture B-C-D-B = 4 points!"),
            ("🏆 Scoring", "• Each captured tile = 1 point\n• More tiles between matches = more points!\n• Try to create long sequences\n• Watch your score grow!"),
            ("💡 Strategy", "• Remember tiles (3 second peek!)\n• Watch the arena carefully\n• Think about bigger matches\n• Sometimes waiting is better")
        ]
        
        var yOffset: CGFloat = 0
        
        for (title, desc) in instructions {
            let box = UIView(frame: CGRect(x: 0, y: yOffset, width: width, height: 10))
            box.backgroundColor = UIColor.systemIndigo.withAlphaComponent(0.08)
            box.layer.cornerRadius = 12
            
            let titleLabel = UILabel(frame: CGRect(x: 15, y: 15, width: width - 30, height: 0))
            titleLabel.text = title
            titleLabel.font = UIFont.boldSystemFont(ofSize: 18)
            titleLabel.textColor = .systemIndigo
            titleLabel.numberOfLines = 0
            titleLabel.sizeToFit()
            box.addSubview(titleLabel)
            
            let descLabel = UILabel(frame: CGRect(x: 15, y: titleLabel.frame.maxY + 8, width: width - 30, height: 0))
            descLabel.text = desc
            descLabel.font = UIFont.systemFont(ofSize: 15)
            descLabel.textColor = .darkGray
            descLabel.numberOfLines = 0
            descLabel.sizeToFit()
            box.addSubview(descLabel)
            
            let boxHeight = descLabel.frame.maxY + 15
            box.frame.size.height = boxHeight
            
            scrollView.addSubview(box)
            yOffset += boxHeight + 15
        }
        
        scrollView.contentSize = CGSize(width: width, height: yOffset)
    }
    
    @objc func dismissTapped() {
        dismiss(animated: true)
    }
}
