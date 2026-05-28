//
//  ViewController.swift
//  RoadRiskRadar
//
//  Created by Ian Fan on 2026/5/28.
//

import UIKit

class ViewController: UIViewController {
    
    private let viewModel: RoadRiskCheckViewModel
    
    private let titleLabel = UILabel()
    private let checkButton = UIButton(type: .system)
    private let riskLevelLabel = UILabel()
    private let nearbyCountLabel = UILabel()
    private let messageLabel = UILabel()
    private let loadingIndicator = UIActivityIndicatorView(style: .medium)
    
    init(viewModel: RoadRiskCheckViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        self.viewModel = RoadRiskModuleFactory.makeRoadRiskCheckViewModel()
        super.init(coder: coder)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupUI()
        bindViewModel()
        
        Task {
            await viewModel.checkNearbyRisk()
        }
    }
    
    private func setupUI() {
        view.backgroundColor = .systemBackground
        title = "道路風險檢查"
        
        titleLabel.text = "RoadRiskRadar"
        titleLabel.font = .boldSystemFont(ofSize: 28)
        titleLabel.textAlignment = .center
        
        checkButton.setTitle("檢查附近事故風險", for: .normal)
        checkButton.titleLabel?.font = .systemFont(ofSize: 18, weight: .medium)
        checkButton.addTarget(
            self,
            action: #selector(checkButtonTapped),
            for: .touchUpInside
        )
        
        riskLevelLabel.text = "風險等級：-"
        nearbyCountLabel.text = "附近事故數：-"
        messageLabel.text = "尚未檢查"
        messageLabel.numberOfLines = 0
        
        let infoStack = UIStackView(arrangedSubviews: [
            riskLevelLabel,
            nearbyCountLabel,
            messageLabel
        ])
        infoStack.axis = .vertical
        infoStack.spacing = 12
        infoStack.alignment = .fill
        
        let mainStack = UIStackView(arrangedSubviews: [
            titleLabel,
            checkButton,
            loadingIndicator,
            infoStack
        ])
        mainStack.axis = .vertical
        mainStack.spacing = 20
        mainStack.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(mainStack)
        
        NSLayoutConstraint.activate([
            mainStack.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 24),
            mainStack.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -24),
            mainStack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40)
        ])
    }
    
    private func bindViewModel() {
        viewModel.onStateChanged = { [weak self] in
            guard let self else { return }
            
            self.riskLevelLabel.text = "風險等級：\(self.viewModel.riskLevelText)"
            self.nearbyCountLabel.text = "附近事故數：\(self.viewModel.nearbyCountText)"
            self.messageLabel.text = self.viewModel.displayMessage
            
            self.checkButton.isEnabled = !self.viewModel.isLoading
            
            if self.viewModel.isLoading {
                self.loadingIndicator.startAnimating()
            } else {
                self.loadingIndicator.stopAnimating()
            }
        }
    }
    
    @objc private func checkButtonTapped() {
        Task {
            await viewModel.checkNearbyRisk()
        }
    }
}

