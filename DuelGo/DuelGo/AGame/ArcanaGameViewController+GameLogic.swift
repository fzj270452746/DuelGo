//
//  ArcanaGameViewController+GameLogic.swift
//  DuelGo
//
//  Created by Zhao on 2025/11/14.
//

import UIKit

extension ArcanaGameViewController {
    
    func initiateGame() {
        victorCongregation = generateNewTiles(count: 9)
        adversaryCongregation = generateNewTiles(count: 9)
        centralArena = []
        
        victorScore = 0
        adversaryScore = 0
        isVictorTurn = true
        chronologyCommencement = Date()
        consecutiveNonWinCount = 0
        
        DispatchQueue.main.async {
            self.renderVictorTiles()
            self.renderAdversaryTiles()
            self.revealTilesTemporarily()
        }
    }
    
    func generateNewTiles(count: Int) -> [MahjongTile] {
        var tiles: [MahjongTile] = []
        for _ in 0..<count {
            let allTiles = TileCongregationGenerator.generateShuffledCongregation()
            tiles.append(allTiles.randomElement()!)
        }
        return tiles
    }
    
    func revealTilesTemporarily() {
        statusLabel.text = "Memorize the tiles..."
        gameInitiated = false
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
            self.concealVictorTiles()
            self.gameInitiated = true
            self.executeAdversaryTurn()
        }
    }
    
    func concealVictorTiles() {
        for subview in victorTileContainer.subviews {
            if let tileView = subview as? MahjongTileView {
                tileView.isConcealed = true
            }
        }
    }
    
    func executeAdversaryTurn() {
        // 自动补充麻将
        replenishAdversaryTiles()
        
        isVictorTurn = false
        statusLabel.text = "Opponent's turn..."
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            let randomIndex = Int.random(in: 0..<self.adversaryCongregation.count)
            let selectedTile = self.adversaryCongregation.remove(at: randomIndex)
            
            self.processTileDeployment(tile: selectedTile, isVictor: false)
        }
    }
    
    func replenishAdversaryTiles() {
        while adversaryCongregation.count < 9 {
            let newTile = TileCongregationGenerator.generateShuffledCongregation().randomElement()!
            adversaryCongregation.append(newTile)
        }
        renderAdversaryTiles()
    }
    
    func replenishVictorTiles() {
        while victorCongregation.count < 9 {
            let newTile = TileCongregationGenerator.generateShuffledCongregation().randomElement()!
            victorCongregation.append(newTile)
        }
        
        // 确保用户手牌中至少有一张能与场上麻将匹配
        ensureWinnableTiles()
        
        renderVictorTiles()
    }
    
    func ensureWinnableTiles() {
        guard !centralArena.isEmpty else { return }
        
        // 检查用户手牌中是否有与场上麻将相同的牌
        var hasMatchingTile = false
        for tile in victorCongregation {
            if centralArena.contains(where: { $0 == tile }) {
                hasMatchingTile = true
                break
            }
        }
        
        // 如果没有匹配的牌，随机替换一张为场上的牌
        if !hasMatchingTile && victorCongregation.count > 0 {
            let arenaTile = centralArena.randomElement()!
            let randomIndex = Int.random(in: 0..<victorCongregation.count)
            victorCongregation[randomIndex] = arenaTile
        }
    }
    
    @objc func victorTileTapped(_ gesture: UITapGestureRecognizer) {
        guard gameInitiated, isVictorTurn else { return }
        guard let tileView = gesture.view as? MahjongTileView else { return }
        
        let index = tileView.tag
        guard index < victorCongregation.count else { return }
        
        tileView.appendOscillationAnimation()
        
        let selectedTile = victorCongregation.remove(at: index)
        
        // 记录连续未赢次数
        trackConsecutiveNonWins(didWin: false)
        
        // 立即补充新麻将
        replenishVictorTiles()
        
        processTileDeployment(tile: selectedTile, isVictor: true)
    }
    
    var consecutiveNonWinCount: Int {
        get {
            return UserDefaults.standard.integer(forKey: "consecutiveNonWinCount")
        }
        set {
            UserDefaults.standard.set(newValue, forKey: "consecutiveNonWinCount")
        }
    }
    
    func trackConsecutiveNonWins(didWin: Bool) {
        if didWin {
            consecutiveNonWinCount = 0
        } else {
            consecutiveNonWinCount += 1
        }
    }
    
    func processTileDeployment(tile: MahjongTile, isVictor: Bool) {
        // 显示出牌动画
        animateTileToArena(tile: tile, isVictor: isVictor) {
            // 动画完成后再处理逻辑
            self.handleTileDeploymentLogic(tile: tile, isVictor: isVictor)
        }
    }
    
    func animateTileToArena(tile: MahjongTile, isVictor: Bool, completion: @escaping () -> Void) {
        // 创建动画麻将视图
        let isIPad = UIDevice.current.userInterfaceIdiom == .pad
        let tileWidth: CGFloat = isIPad ? 60 : 45
        let tileHeight: CGFloat = isIPad ? 75 : 55
        
        let animatedTileView = MahjongTileView(tile: tile)
        animatedTileView.isConcealed = false
        view.addSubview(animatedTileView)
        
        // 确定起始位置
        let startFrame: CGRect
        if isVictor {
            // 从下方用户区域中心开始
            let centerX = victorScrollView.center.x
            let centerY = victorScrollView.frame.origin.y + victorScrollView.bounds.height / 2
            startFrame = CGRect(x: centerX - tileWidth / 2, y: centerY - tileHeight / 2, width: tileWidth, height: tileHeight)
        } else {
            // 从上方系统区域中心开始
            let centerX = adversaryScrollView.center.x
            let centerY = adversaryScrollView.frame.origin.y + adversaryScrollView.bounds.height / 2
            startFrame = CGRect(x: centerX - tileWidth / 2, y: centerY - tileHeight / 2, width: tileWidth, height: tileHeight)
        }
        
        // 目标位置（中间容器中心）
        let targetCenterX = centralArenaContainer.center.x
        let targetCenterY = centralArenaContainer.center.y
        let endFrame = CGRect(x: targetCenterX - tileWidth / 2, y: targetCenterY - tileHeight / 2, width: tileWidth, height: tileHeight)
        
        animatedTileView.frame = startFrame
        animatedTileView.alpha = 1
        animatedTileView.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
        
        // 增强阴影效果
        animatedTileView.layer.shadowColor = UIColor.black.cgColor
        animatedTileView.layer.shadowOffset = CGSize(width: 0, height: 4)
        animatedTileView.layer.shadowRadius = 8
        animatedTileView.layer.shadowOpacity = 0.5
        
        // 执行移动动画（分两个阶段：放大 + 移动）
        UIView.animate(withDuration: 0.2, delay: 0, options: .curveEaseOut, animations: {
            animatedTileView.transform = CGAffineTransform(scaleX: 1.2, y: 1.2)
        }) { _ in
            // 第二阶段：移动到目标位置并缩小
            UIView.animate(withDuration: 0.4, delay: 0, options: .curveEaseInOut, animations: {
                animatedTileView.frame = endFrame
                animatedTileView.transform = CGAffineTransform(scaleX: 1.0, y: 1.0)
            }) { _ in
                // 添加落地效果
                UIView.animate(withDuration: 0.1, animations: {
                    animatedTileView.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
                }) { _ in
                    UIView.animate(withDuration: 0.1, animations: {
                        animatedTileView.transform = .identity
                    }) { _ in
                        // 动画完成，移除动画视图
                        animatedTileView.removeFromSuperview()
                        completion()
                    }
                }
            }
        }
    }
    
    func handleTileDeploymentLogic(tile: MahjongTile, isVictor: Bool) {
        centralArena.append(tile)
        
        let matchingIndices = detectMatchingTiles(for: tile)
        
        if let (firstIndex, lastIndex) = matchingIndices {
            let capturedTiles = Array(centralArena[firstIndex...lastIndex])
            let points = capturedTiles.count
            
            // 先渲染场上的牌（包括刚出的牌）
            renderCentralArena()
            
            if isVictor {
                // 高亮显示即将被捕获的牌
                highlightCapturedTiles(from: firstIndex, to: lastIndex)
                
                // 用户赢牌：停留1秒后再显示得分和消失麻将
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                    // 移除捕获的牌
                    self.centralArena.removeSubrange(firstIndex...lastIndex)
                    self.victorScore += points
                    self.trackConsecutiveNonWins(didWin: true)
                    
                    // 重新渲染（移除捕获的牌）- 添加消失动画
                    self.animateRemovingCapturedTiles {
                        self.renderCentralArena()
                    }
                    
                    // 显示得分
                    self.statusLabel.text = "🎉 Match found! You earned +\(points) points!"
                    self.showPointsAnimation(points: points, isVictor: true)
                    
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                        self.proceedToNextTurn()
                    }
                }
            } else {
                // 系统赢牌：正常处理
                centralArena.removeSubrange(firstIndex...lastIndex)
                adversaryScore += points
                
                renderCentralArena()
                renderAdversaryTiles()
                statusLabel.text = "Opponent earned +\(points) points!"
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                    self.proceedToNextTurn()
                }
            }
        } else {
            renderCentralArena()
            
            if isVictor {
                // 检查连续未赢次数
                if consecutiveNonWinCount >= 4 {
                    // 连续5次未赢，强制添加可赢的牌
                    forceAddWinnableTile()
                }
                statusLabel.text = "No match. Opponent's turn..."
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                    self.executeAdversaryTurn()
                }
            } else {
                renderAdversaryTiles()
                statusLabel.text = "No match. Your turn!"
                isVictorTurn = true
            }
        }
    }
    
    func forceAddWinnableTile() {
        guard !centralArena.isEmpty, !victorCongregation.isEmpty else { return }
        
        // 从场上随机选一张牌
        let arenaTile = centralArena.randomElement()!
        
        // 替换用户手中的最后一张牌
        victorCongregation[victorCongregation.count - 1] = arenaTile
        
        // 重置计数器
        consecutiveNonWinCount = 0
        
        // 重新渲染
        renderVictorTiles()
        
        // 提示用户
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.showHintAnimation()
        }
    }
    
    func showHintAnimation() {
        let hintLabel = UILabel()
        hintLabel.text = "💡 Lucky Tile Added!"
        hintLabel.font = UIFont.boldSystemFont(ofSize: 24)
        hintLabel.textColor = .systemGreen
        hintLabel.textAlignment = .center
        hintLabel.translatesAutoresizingMaskIntoConstraints = false
        hintLabel.layer.shadowColor = UIColor.black.cgColor
        hintLabel.layer.shadowOffset = CGSize(width: 0, height: 2)
        hintLabel.layer.shadowRadius = 4
        hintLabel.layer.shadowOpacity = 0.5
        
        view.addSubview(hintLabel)
        
        NSLayoutConstraint.activate([
            hintLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            hintLabel.bottomAnchor.constraint(equalTo: victorScrollView.topAnchor, constant: -20)
        ])
        
        hintLabel.alpha = 0
        hintLabel.transform = CGAffineTransform(translationX: 0, y: 20)
        
        UIView.animate(withDuration: 0.3, animations: {
            hintLabel.alpha = 1
            hintLabel.transform = .identity
        }) { _ in
            UIView.animate(withDuration: 0.3, delay: 1.5, animations: {
                hintLabel.alpha = 0
                hintLabel.transform = CGAffineTransform(translationX: 0, y: -20)
            }) { _ in
                hintLabel.removeFromSuperview()
            }
        }
    }
    
    func highlightCapturedTiles(from startIndex: Int, to endIndex: Int) {
        // 高亮显示即将被捕获的牌
        for subview in arenaContentView.subviews {
            guard let tileView = subview as? MahjongTileView else { continue }
            
            // 为捕获的牌添加脉冲动画
            UIView.animate(withDuration: 0.3, delay: 0, options: [.autoreverse, .repeat], animations: {
                tileView.transform = CGAffineTransform(scaleX: 1.1, y: 1.1)
                tileView.layer.shadowColor = UIColor.systemYellow.cgColor
                tileView.layer.shadowOffset = CGSize(width: 0, height: 0)
                tileView.layer.shadowRadius = 10
                tileView.layer.shadowOpacity = 0.8
            })
        }
    }
    
    func animateRemovingCapturedTiles(completion: @escaping () -> Void) {
        // 停止所有动画
        for subview in arenaContentView.subviews {
            subview.layer.removeAllAnimations()
        }
        
        // 收集所有要移除的视图
        let tilesToRemove = arenaContentView.subviews.filter { $0 is MahjongTileView }
        
        // 为即将消失的牌添加消失动画
        UIView.animate(withDuration: 0.3, animations: {
            for tileView in tilesToRemove {
                tileView.alpha = 0
                tileView.transform = CGAffineTransform(scaleX: 0.5, y: 0.5)
            }
        }) { _ in
            completion()
        }
    }
    
    func showPointsAnimation(points: Int, isVictor: Bool) {
        let pointsLabel = UILabel()
        pointsLabel.text = "+\(points)"
        pointsLabel.font = UIFont.boldSystemFont(ofSize: 40)
        pointsLabel.textColor = .systemYellow
        pointsLabel.textAlignment = .center
        pointsLabel.translatesAutoresizingMaskIntoConstraints = false
        pointsLabel.layer.shadowColor = UIColor.black.cgColor
        pointsLabel.layer.shadowOffset = CGSize(width: 0, height: 2)
        pointsLabel.layer.shadowRadius = 4
        pointsLabel.layer.shadowOpacity = 0.5
        
        view.addSubview(pointsLabel)
        
        NSLayoutConstraint.activate([
            pointsLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            pointsLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
        
        pointsLabel.transform = CGAffineTransform(scaleX: 0.5, y: 0.5)
        pointsLabel.alpha = 0
        
        UIView.animate(withDuration: 0.3, animations: {
            pointsLabel.transform = CGAffineTransform(scaleX: 1.2, y: 1.2)
            pointsLabel.alpha = 1
        }) { _ in
            UIView.animate(withDuration: 0.2, delay: 0.5, animations: {
                pointsLabel.transform = CGAffineTransform(scaleX: 1.5, y: 1.5)
                pointsLabel.alpha = 0
            }) { _ in
                pointsLabel.removeFromSuperview()
            }
        }
    }
    
    func detectMatchingTiles(for tile: MahjongTile) -> (Int, Int)? {
        guard centralArena.count > 1 else { return nil }
        
        let lastIndex = centralArena.count - 1
        
        for i in (0..<lastIndex).reversed() {
            if centralArena[i] == tile {
                return (i, lastIndex)
            }
        }
        
        return nil
    }
    
    func proceedToNextTurn() {
        // 游戏无限进行，不再检查是否结束
        if isVictorTurn {
            statusLabel.text = "Your turn! Continue..."
        } else {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                self.executeAdversaryTurn()
            }
        }
    }
    
    @objc func retreatTapped() {
        let duration = Date().timeIntervalSince(chronologyCommencement ?? Date())
        let finalScore = victorScore
        let adversaryFinalScore = adversaryScore
        let isVictorious = finalScore > adversaryFinalScore
        
        let chronicle = GameChronicle(timestamp: Date(), victorScore: finalScore, adversaryScore: adversaryFinalScore, isVictorious: isVictorious, chronologyDuration: duration)
        ArcanaStateManager.shared.preserveChronicle(chronicle)
        
        let message = "Game Summary\n\nYour Score: \(finalScore)\nOpponent: \(adversaryFinalScore)\nDuration: \(Int(duration))s"
        
        let alert = UIAlertController(title: "Leave Game", message: message, preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "Exit", style: .destructive) { _ in
            self.navigationController?.popViewController(animated: true)
        })
        
        alert.addAction(UIAlertAction(title: "Continue Playing", style: .cancel))
        
        present(alert, animated: true)
    }
}

