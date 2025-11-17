//
//  ArcanaGameViewController+Layout.swift
//  DuelGo
//
//  Created by Zhao on 2025/11/14.
//

import UIKit

extension ArcanaGameViewController {
    
    func assembleInterface() {
        view.addSubview(adversaryLabel)
        view.addSubview(adversaryScoreLabel)
        view.addSubview(adversaryScrollView)
        adversaryScrollView.addSubview(adversaryTileContainer)
        
        view.addSubview(centralArenaContainer)
        centralArenaContainer.addSubview(arenaContentView)
        
        view.addSubview(statusLabel)
        view.addSubview(victorLabel)
        view.addSubview(victorScoreLabel)
        view.addSubview(victorScrollView)
        victorScrollView.addSubview(victorTileContainer)
        
        let isIPad = UIDevice.current.userInterfaceIdiom == .pad
        let horizontalPadding: CGFloat = isIPad ? 60 : 20
        let adversaryHeight: CGFloat = isIPad ? 80 : 60
        let victorHeight: CGFloat = isIPad ? 80 : 60  // 与上方相同高度
        let initialArenaHeight: CGFloat = isIPad ? 200 : 150
        
        arenaHeightConstraint = centralArenaContainer.heightAnchor.constraint(equalToConstant: initialArenaHeight)
        
        NSLayoutConstraint.activate([
            adversaryLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            adversaryLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            adversaryScoreLabel.topAnchor.constraint(equalTo: adversaryLabel.bottomAnchor, constant: 5),
            adversaryScoreLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            adversaryScrollView.topAnchor.constraint(equalTo: adversaryScoreLabel.bottomAnchor, constant: 15),
            adversaryScrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: horizontalPadding),
            adversaryScrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -horizontalPadding),
            adversaryScrollView.heightAnchor.constraint(equalToConstant: adversaryHeight),
            
            adversaryTileContainer.topAnchor.constraint(equalTo: adversaryScrollView.topAnchor),
            adversaryTileContainer.leadingAnchor.constraint(equalTo: adversaryScrollView.leadingAnchor),
            adversaryTileContainer.trailingAnchor.constraint(equalTo: adversaryScrollView.trailingAnchor),
            adversaryTileContainer.bottomAnchor.constraint(equalTo: adversaryScrollView.bottomAnchor),
            adversaryTileContainer.heightAnchor.constraint(equalTo: adversaryScrollView.heightAnchor),
            
            centralArenaContainer.topAnchor.constraint(equalTo: adversaryScrollView.bottomAnchor, constant: 20),
            centralArenaContainer.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: horizontalPadding),
            centralArenaContainer.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -horizontalPadding),
            arenaHeightConstraint,
            
            arenaContentView.topAnchor.constraint(equalTo: centralArenaContainer.topAnchor, constant: 10),
            arenaContentView.leadingAnchor.constraint(equalTo: centralArenaContainer.leadingAnchor, constant: 10),
            arenaContentView.trailingAnchor.constraint(equalTo: centralArenaContainer.trailingAnchor, constant: -10),
            arenaContentView.bottomAnchor.constraint(equalTo: centralArenaContainer.bottomAnchor, constant: -10),
            
            statusLabel.topAnchor.constraint(equalTo: centralArenaContainer.bottomAnchor, constant: 15),
            statusLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            statusLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            victorLabel.bottomAnchor.constraint(equalTo: victorScoreLabel.topAnchor, constant: -5),
            victorLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            victorScoreLabel.bottomAnchor.constraint(equalTo: victorScrollView.topAnchor, constant: -15),
            victorScoreLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            victorScrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: horizontalPadding),
            victorScrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -horizontalPadding),
            victorScrollView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
            victorScrollView.heightAnchor.constraint(equalToConstant: victorHeight),
            
            victorTileContainer.topAnchor.constraint(equalTo: victorScrollView.topAnchor),
            victorTileContainer.leadingAnchor.constraint(equalTo: victorScrollView.leadingAnchor),
            victorTileContainer.trailingAnchor.constraint(equalTo: victorScrollView.trailingAnchor),
            victorTileContainer.bottomAnchor.constraint(equalTo: victorScrollView.bottomAnchor),
            victorTileContainer.heightAnchor.constraint(equalTo: victorScrollView.heightAnchor)
        ])
    }
    
    func renderVictorTiles() {
        victorTileContainer.subviews.forEach { $0.removeFromSuperview() }
        
        guard !victorCongregation.isEmpty else {
            victorTileContainer.widthAnchor.constraint(equalTo: victorScrollView.widthAnchor).isActive = true
            return
        }
        
        let isIPad = UIDevice.current.userInterfaceIdiom == .pad
        let availableHeight = victorScrollView.bounds.height
        
        // 使用与上方系统麻将相同的尺寸计算逻辑
        let spacing: CGFloat = isIPad ? 8 : 6
        let minTileWidth: CGFloat = isIPad ? 50 : 40
        let maxTileWidth: CGFloat = isIPad ? 80 : 60
        
        let availableWidth = victorScrollView.bounds.width
        let totalSpacing = CGFloat(victorCongregation.count - 1) * spacing
        let availableForTiles = availableWidth - totalSpacing
        var tileWidth = availableForTiles / CGFloat(victorCongregation.count)
        tileWidth = min(maxTileWidth, max(minTileWidth, tileWidth))
        
        let tileHeight = availableHeight
        let totalWidth = CGFloat(victorCongregation.count) * tileWidth + totalSpacing
        
        // 设置容器宽度以支持滚动
        for constraint in victorTileContainer.constraints where constraint.firstAttribute == .width {
            constraint.isActive = false
        }
        victorTileContainer.widthAnchor.constraint(equalToConstant: max(totalWidth, availableWidth)).isActive = true
        
        let startX = max(0, (availableWidth - totalWidth) / 2)
        
        for (index, tile) in victorCongregation.enumerated() {
            let tileView = MahjongTileView(tile: tile)
            tileView.frame = CGRect(x: startX + CGFloat(index) * (tileWidth + spacing), y: 0, width: tileWidth, height: tileHeight)
            tileView.isConcealed = gameInitiated // 游戏开始后就隐藏
            tileView.tag = index
            
            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(victorTileTapped(_:)))
            tileView.addGestureRecognizer(tapGesture)
            tileView.isUserInteractionEnabled = true
            
            victorTileContainer.addSubview(tileView)
            
            if gameInitiated {
                tileView.alpha = 0
                tileView.appendMaterializeAnimation(delay: Double(index) * 0.05)
            }
        }
        
        victorScrollView.contentSize = CGSize(width: max(totalWidth, availableWidth), height: victorScrollView.bounds.height)
    }
    
    func renderAdversaryTiles() {
        adversaryTileContainer.subviews.forEach { $0.removeFromSuperview() }
        
        guard !adversaryCongregation.isEmpty else {
            adversaryTileContainer.widthAnchor.constraint(equalTo: adversaryScrollView.widthAnchor).isActive = true
            return
        }
        
        let isIPad = UIDevice.current.userInterfaceIdiom == .pad
        let availableWidth = adversaryScrollView.bounds.width
        
        // 计算麻将尺寸，确保不超过屏幕宽度
        let spacing: CGFloat = isIPad ? 8 : 6
        let minTileWidth: CGFloat = isIPad ? 50 : 40
        let maxTileWidth: CGFloat = isIPad ? 80 : 60
        
        let totalSpacing = CGFloat(adversaryCongregation.count - 1) * spacing
        let availableForTiles = availableWidth - totalSpacing
        var tileWidth = availableForTiles / CGFloat(adversaryCongregation.count)
        tileWidth = min(maxTileWidth, max(minTileWidth, tileWidth))
        
        let tileHeight = adversaryScrollView.bounds.height
        let totalWidth = CGFloat(adversaryCongregation.count) * tileWidth + totalSpacing
        
        // 设置容器宽度
        for constraint in adversaryTileContainer.constraints where constraint.firstAttribute == .width {
            constraint.isActive = false
        }
        adversaryTileContainer.widthAnchor.constraint(equalToConstant: max(totalWidth, availableWidth)).isActive = true
        
        let startX = max(0, (availableWidth - totalWidth) / 2)
        
        for (index, tile) in adversaryCongregation.enumerated() {
            let tileView = MahjongTileView(tile: tile)
            tileView.frame = CGRect(x: startX + CGFloat(index) * (tileWidth + spacing), y: 0, width: tileWidth, height: tileHeight)
            tileView.isConcealed = true
            adversaryTileContainer.addSubview(tileView)
        }
        
        adversaryScrollView.contentSize = CGSize(width: max(totalWidth, availableWidth), height: adversaryScrollView.bounds.height)
    }
    
    func renderCentralArena() {
        arenaContentView.subviews.forEach { $0.removeFromSuperview() }
        
        guard !centralArena.isEmpty else { return }
        
        let isIPad = UIDevice.current.userInterfaceIdiom == .pad
        let containerWidth = arenaContentView.bounds.width
        let containerHeight = arenaContentView.bounds.height
        
        // 计算麻将尺寸
        var tileWidth: CGFloat = isIPad ? 60 : 45
        var tileHeight: CGFloat = isIPad ? 75 : 55
        let spacing: CGFloat = isIPad ? 8 : 6
        
        // 计算每行能放多少个麻将
        var tilesPerRow = Int((containerWidth + spacing) / (tileWidth + spacing))
        tilesPerRow = max(1, tilesPerRow)
        
        // 计算需要多少行
        let rowCount = (centralArena.count + tilesPerRow - 1) / tilesPerRow
        
        // 如果行数过多，尝试缩小麻将尺寸
        let minTileHeight: CGFloat = isIPad ? 50 : 35
        if CGFloat(rowCount) * (tileHeight + spacing) > containerHeight {
            let availableHeight = containerHeight - CGFloat(rowCount - 1) * spacing
            tileHeight = max(minTileHeight, availableHeight / CGFloat(rowCount))
            tileWidth = tileHeight * 0.8 // 保持比例
            
            // 重新计算每行麻将数
            tilesPerRow = Int((containerWidth + spacing) / (tileWidth + spacing))
            tilesPerRow = max(1, tilesPerRow)
        }
        
        // 布局麻将
        for (index, tile) in centralArena.enumerated() {
            let row = index / tilesPerRow
            let col = index % tilesPerRow
            
            let x = CGFloat(col) * (tileWidth + spacing)
            let y = CGFloat(row) * (tileHeight + spacing)
            
            let tileView = MahjongTileView(tile: tile)
            tileView.frame = CGRect(x: x, y: y, width: tileWidth, height: tileHeight)
            arenaContentView.addSubview(tileView)
        }
        
        // 动态调整容器高度
        let totalHeight = CGFloat(rowCount) * tileHeight + CGFloat(rowCount - 1) * spacing
        updateArenaHeight(totalHeight + 20)
    }
    
    func updateArenaHeight(_ contentHeight: CGFloat) {
        let isIPad = UIDevice.current.userInterfaceIdiom == .pad
        let minHeight: CGFloat = isIPad ? 150 : 120
        let maxHeight: CGFloat = isIPad ? 300 : 220
        
        let newHeight = min(maxHeight, max(minHeight, contentHeight))
        
        UIView.animate(withDuration: 0.3) {
            self.arenaHeightConstraint.constant = newHeight
            self.view.layoutIfNeeded()
        }
    }
    
    func updateScoreLabels() {
        DispatchQueue.main.async {
            self.victorScoreLabel.text = "Score: \(self.victorScore)"
            self.adversaryScoreLabel.text = "Score: \(self.adversaryScore)"
        }
    }
}

