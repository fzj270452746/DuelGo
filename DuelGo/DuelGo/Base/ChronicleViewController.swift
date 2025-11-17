//
//  ChronicleViewController.swift
//  DuelGo
//
//  Created by Zhao on 2025/11/14.
//

import UIKit

class ChronicleViewController: UIViewController {
    
    var chronicles: [GameChronicle] = []
    var tableView: UITableView!
    var emptyLabel: UILabel!
    var clearButton: UIButton!
    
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
        let buttonHeight: CGFloat = 44
        let buttonY: CGFloat = 60
        let containerY = buttonY + buttonHeight + 30
        let containerHeight = view.bounds.height - containerY - 60
        
        // Close按钮 - 左上角外部
        let closeButton = UIButton(frame: CGRect(x: padding, y: buttonY, width: 100, height: buttonHeight))
        closeButton.setTitle("Close", for: .normal)
        closeButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16)
        closeButton.setTitleColor(.white, for: .normal)
        closeButton.backgroundColor = UIColor.systemIndigo.withAlphaComponent(0.9)
        closeButton.layer.cornerRadius = 12
        closeButton.layer.shadowColor = UIColor.black.cgColor
        closeButton.layer.shadowOffset = CGSize(width: 0, height: 2)
        closeButton.layer.shadowRadius = 4
        closeButton.layer.shadowOpacity = 0.3
        closeButton.addTarget(self, action: #selector(closeTapped), for: .touchUpInside)
        view.addSubview(closeButton)
        
        // Clear按钮 - 右上角外部
        clearButton = UIButton(frame: CGRect(x: view.bounds.width - padding - 100, y: buttonY, width: 100, height: buttonHeight))
        clearButton.setTitle("Clear All", for: .normal)
        clearButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 16)
        clearButton.setTitleColor(.systemRed, for: .normal)
        clearButton.backgroundColor = UIColor.systemRed.withAlphaComponent(0.15)
        clearButton.layer.cornerRadius = 12
        clearButton.layer.borderWidth = 2
        clearButton.layer.borderColor = UIColor.systemRed.cgColor
        clearButton.layer.shadowColor = UIColor.black.cgColor
        clearButton.layer.shadowOffset = CGSize(width: 0, height: 2)
        clearButton.layer.shadowRadius = 4
        clearButton.layer.shadowOpacity = 0.3
        clearButton.addTarget(self, action: #selector(clearAllTapped), for: .touchUpInside)
        view.addSubview(clearButton)
        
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
        titleLabel.text = "Game Records"
        titleLabel.font = UIFont.boldSystemFont(ofSize: 28)
        titleLabel.textColor = .systemIndigo
        titleLabel.textAlignment = .center
        container.addSubview(titleLabel)
        
        // TableView
        tableView = UITableView(frame: CGRect(x: 15, y: 75, width: containerWidth - 30, height: containerHeight - 95))
        tableView.backgroundColor = .clear
        tableView.separatorStyle = .none
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(RecordCell.self, forCellReuseIdentifier: "Cell")
        container.addSubview(tableView)
        
        // 空状态标签
        emptyLabel = UILabel(frame: CGRect(x: 40, y: containerHeight / 2 - 40, width: containerWidth - 80, height: 80))
        emptyLabel.text = "No game records yet.\nStart playing to see your history!"
        emptyLabel.font = UIFont.systemFont(ofSize: 18, weight: .medium)
        emptyLabel.textColor = .systemGray
        emptyLabel.textAlignment = .center
        emptyLabel.numberOfLines = 0
        container.addSubview(emptyLabel)
        
        // 加载数据
        loadData()
    }
    
    func loadData() {
        chronicles = ArcanaStateManager.shared.retrieveChronicles()
        let isEmpty = chronicles.isEmpty
        
        emptyLabel.isHidden = !isEmpty
        clearButton.isHidden = isEmpty
        tableView.isHidden = isEmpty
        
        tableView.reloadData()
    }
    
    @objc func closeTapped() {
        dismiss(animated: true)
    }
    
    @objc func clearAllTapped() {
        let alert = UIAlertController(title: "Clear All Records", message: "Are you sure?", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Delete", style: .destructive) { _ in
            ArcanaStateManager.shared.obliterateChronicles()
            self.loadData()
        })
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        present(alert, animated: true)
    }
}

extension ChronicleViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return chronicles.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath) as! RecordCell
        cell.configure(with: chronicles[indexPath.row])
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 120
    }
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            ArcanaStateManager.shared.obliterateSingleChronicle(at: indexPath.row)
            chronicles.remove(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .fade)
            loadData()
        }
    }
}

class RecordCell: UITableViewCell {
    let cardView = UIView()
    let resultLabel = UILabel()
    let dateLabel = UILabel()
    let scoreLabel = UILabel()
    let durationLabel = UILabel()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        backgroundColor = .clear
        selectionStyle = .none
        
        cardView.backgroundColor = .white
        cardView.layer.cornerRadius = 12
        cardView.layer.shadowColor = UIColor.black.cgColor
        cardView.layer.shadowOffset = CGSize(width: 0, height: 2)
        cardView.layer.shadowRadius = 4
        cardView.layer.shadowOpacity = 0.1
        contentView.addSubview(cardView)
        
        resultLabel.font = UIFont.boldSystemFont(ofSize: 20)
        cardView.addSubview(resultLabel)
        
        dateLabel.font = UIFont.systemFont(ofSize: 14, weight: .medium)
        dateLabel.textColor = .systemGray
        cardView.addSubview(dateLabel)
        
        scoreLabel.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        scoreLabel.textColor = .systemIndigo
        scoreLabel.numberOfLines = 0
        cardView.addSubview(scoreLabel)
        
        durationLabel.font = UIFont.systemFont(ofSize: 14)
        durationLabel.textColor = .systemGray2
        cardView.addSubview(durationLabel)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        cardView.frame = contentView.bounds.insetBy(dx: 5, dy: 5)
        resultLabel.frame = CGRect(x: 15, y: 15, width: 150, height: 25)
        dateLabel.frame = CGRect(x: cardView.bounds.width - 135, y: 18, width: 120, height: 20)
        scoreLabel.frame = CGRect(x: 15, y: 48, width: cardView.bounds.width - 30, height: 25)
        durationLabel.frame = CGRect(x: 15, y: 78, width: cardView.bounds.width - 30, height: 20)
    }
    
    func configure(with chronicle: GameChronicle) {
        if chronicle.isVictorious {
            resultLabel.text = "🏆 Victory"
            resultLabel.textColor = .systemGreen
        } else if chronicle.victorScore < chronicle.adversaryScore {
            resultLabel.text = "❌ Defeat"
            resultLabel.textColor = .systemRed
        } else {
            resultLabel.text = "🤝 Draw"
            resultLabel.textColor = .systemOrange
        }
        
        dateLabel.text = chronicle.formattedTimestamp
        scoreLabel.text = "You: \(chronicle.victorScore)  vs  Opponent: \(chronicle.adversaryScore)"
        durationLabel.text = "Duration: \(chronicle.durationText)"
    }
}
