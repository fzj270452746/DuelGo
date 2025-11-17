//
//  ArcanaGameViewController.swift
//  DuelGo
//
//  Created by Zhao on 2025/11/14.
//

import UIKit

class ArcanaGameViewController: BaseViewController {
    
    // MARK: - Properties
    var victorCongregation: [MahjongTile] = []
    var adversaryCongregation: [MahjongTile] = []
    var centralArena: [MahjongTile] = []
    
    var victorScore: Int = 0 {
        didSet { updateScoreLabels() }
    }
    
    var adversaryScore: Int = 0 {
        didSet { updateScoreLabels() }
    }
    
    var isVictorTurn: Bool = true
    var gameInitiated: Bool = false
    var chronologyCommencement: Date?
    
    // MARK: - UI Components
    let adversaryLabel: UILabel = {
        let label = UILabel()
        label.text = "Opponent"
        label.font = UIFont.boldSystemFont(ofSize: 20)
        label.textColor = .white
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    let adversaryScoreLabel: UILabel = {
        let label = UILabel()
        label.text = "Score: 0"
        label.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        label.textColor = .white
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    let adversaryScrollView: UIScrollView = {
        let scrollView = UIScrollView()
        scrollView.showsHorizontalScrollIndicator = false
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        return scrollView
    }()
    
    let adversaryTileContainer: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    let centralArenaContainer: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor.white.withAlphaComponent(0.15)
        view.layer.cornerRadius = 15
        view.layer.borderWidth = 2
        view.layer.borderColor = UIColor.white.withAlphaComponent(0.3).cgColor
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    let arenaContentView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    var arenaHeightConstraint: NSLayoutConstraint!
    
    let victorScrollView: UIScrollView = {
        let scrollView = UIScrollView()
        scrollView.showsHorizontalScrollIndicator = false
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        return scrollView
    }()
    
    let victorLabel: UILabel = {
        let label = UILabel()
        label.text = "You"
        label.font = UIFont.boldSystemFont(ofSize: 20)
        label.textColor = .white
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    let victorScoreLabel: UILabel = {
        let label = UILabel()
        label.text = "Score: 0"
        label.font = UIFont.systemFont(ofSize: 16, weight: .medium)
        label.textColor = .white
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    let victorTileContainer: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    let statusLabel: UILabel = {
        let label = UILabel()
        label.text = "Memorize the tiles..."
        label.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        label.textColor = .white
        label.textAlignment = .center
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        label.layer.shadowColor = UIColor.black.cgColor
        label.layer.shadowOffset = CGSize(width: 0, height: 2)
        label.layer.shadowRadius = 3
        label.layer.shadowOpacity = 0.5
        return label
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        assembleInterface()
        initiateGame()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(false, animated: animated)
        configureNavigationBar()
    }
    
    func configureNavigationBar() {
        navigationController?.navigationBar.setBackgroundImage(UIImage(), for: .default)
        navigationController?.navigationBar.shadowImage = UIImage()
        navigationController?.navigationBar.isTranslucent = true
        navigationController?.navigationBar.tintColor = .white
        
        let retreatButton = UIBarButtonItem(image: UIImage(systemName: "chevron.left.circle.fill"), style: .plain, target: self, action: #selector(retreatTapped))
        navigationItem.leftBarButtonItem = retreatButton
        
        let title = UILabel()
        title.text = "Mahjong Duel"
        title.font = UIFont.boldSystemFont(ofSize: 20)
        title.textColor = .white
        navigationItem.titleView = title
    }
}

