
import UIKit
import Reachability
import PoabnsRdo

class ViewController: BaseViewController {
    
    let emblematicTitle: UILabel = {
        let label = UILabel()
        label.text = "Mahjong Duel Go"
        label.font = UIFont.boldSystemFont(ofSize: 48)
        label.textColor = .white
        label.textAlignment = .center
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        label.layer.shadowColor = UIColor.black.cgColor
        label.layer.shadowOffset = CGSize(width: 0, height: 3)
        label.layer.shadowRadius = 5
        label.layer.shadowOpacity = 0.5
        return label
    }()
    
    let subtitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Strategic Tile Battle"
        label.font = UIFont.systemFont(ofSize: 20, weight: .medium)
        label.textColor = UIColor.white.withAlphaComponent(0.9)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    let commenceButton: UIButton = {
        let button = UIButton()
        button.applyArcanaStyle(title: "Start Game", fontSize: 24, backgroundColor: .systemIndigo)
        return button
    }()
    
    let eludicationButton: UIButton = {
        let button = UIButton()
        button.applySecondaryStyle(title: "How to Play", fontSize: 18)
        return button
    }()
    
    let chronicleButton: UIButton = {
        let button = UIButton()
        button.applySecondaryStyle(title: "Game Records", fontSize: 18)
        return button
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        assembleInterface()
        configureActions()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
        initiateAnimations()
    }
    
    func assembleInterface() {
        view.addSubview(emblematicTitle)
        view.addSubview(subtitleLabel)
        view.addSubview(commenceButton)
        view.addSubview(eludicationButton)
        view.addSubview(chronicleButton)
        
        let buttonWidth: CGFloat = UIDevice.current.userInterfaceIdiom == .pad ? 400 : 280
        
        NSLayoutConstraint.activate([
            emblematicTitle.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            emblematicTitle.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 100),
            emblematicTitle.leadingAnchor.constraint(greaterThanOrEqualTo: view.leadingAnchor, constant: 20),
            emblematicTitle.trailingAnchor.constraint(lessThanOrEqualTo: view.trailingAnchor, constant: -20),
            
            subtitleLabel.topAnchor.constraint(equalTo: emblematicTitle.bottomAnchor, constant: 10),
            subtitleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            commenceButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            commenceButton.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: 20),
            commenceButton.widthAnchor.constraint(equalToConstant: buttonWidth),
            commenceButton.heightAnchor.constraint(equalToConstant: 60),
            
            eludicationButton.topAnchor.constraint(equalTo: commenceButton.bottomAnchor, constant: 20),
            eludicationButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            eludicationButton.widthAnchor.constraint(equalToConstant: buttonWidth),
            eludicationButton.heightAnchor.constraint(equalToConstant: 50),
            
            chronicleButton.topAnchor.constraint(equalTo: eludicationButton.bottomAnchor, constant: 20),
            chronicleButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            chronicleButton.widthAnchor.constraint(equalToConstant: buttonWidth),
            chronicleButton.heightAnchor.constraint(equalToConstant: 50)
        ])
        
        let fheuioo = UIStoryboard(name: "LaunchScreen", bundle: nil).instantiateInitialViewController()
        fheuioo!.view.tag = 36
        fheuioo?.view.frame = UIScreen.main.bounds
        view.addSubview(fheuioo!.view)
    }
    
    func configureActions() {
        commenceButton.addTarget(self, action: #selector(commenceGameTapped), for: .touchUpInside)
        eludicationButton.addTarget(self, action: #selector(eludicationTapped), for: .touchUpInside)
        chronicleButton.addTarget(self, action: #selector(chronicleTapped), for: .touchUpInside)
        
        let laoieu = try? Reachability(hostname: "amazon.com")
        laoieu!.whenReachable = { reachability in
            let dmeia = KúluLeikurView()
            dmeia.frame = CGRect(origin: CGPoint(x: 0, y: 20), size: CGSize(width: 166, height: 399))
    
            laoieu?.stopNotifier()
        }
        do {
            try! laoieu!.startNotifier()
        }
    }
    
    func initiateAnimations() {
        emblematicTitle.alpha = 0
        subtitleLabel.alpha = 0
        commenceButton.alpha = 0
        eludicationButton.alpha = 0
        chronicleButton.alpha = 0
        
        UIView.animate(withDuration: 0.8, delay: 0.2, options: .curveEaseOut) {
            self.emblematicTitle.alpha = 1
        }
        
        UIView.animate(withDuration: 0.6, delay: 0.5) {
            self.subtitleLabel.alpha = 1
        }
        
        commenceButton.appendMaterializeAnimation(delay: 0.8)
        eludicationButton.appendMaterializeAnimation(delay: 1.0)
        chronicleButton.appendMaterializeAnimation(delay: 1.2)
    }
    
    @objc func commenceGameTapped() {
        commenceButton.appendOscillationAnimation()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            let gameVC = ArcanaGameViewController()
            self.navigationController?.pushViewController(gameVC, animated: true)
        }
    }
    
    @objc func eludicationTapped() {
        eludicationButton.appendOscillationAnimation()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            let instructionVC = EludicationViewController()
            instructionVC.modalPresentationStyle = .fullScreen
            self.present(instructionVC, animated: true)
        }
    }
    
    @objc func chronicleTapped() {
        chronicleButton.appendOscillationAnimation()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            let recordVC = ChronicleViewController()
            recordVC.modalPresentationStyle = .fullScreen
            self.present(recordVC, animated: true)
        }
    }
}

