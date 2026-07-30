//
//  Untitled.swift
//  ExpenseTrackerHomeWork
//
//  Created by Cicek on 30.07.26.
//

import UIKit
import SnapKit

final class LoginViewController: UIViewController {
    
    private let loginView = LoginView()
    
    var onLogin: ((String, String) -> Void)?
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupUI()
    }
    
    private func setupUI() {
        addSubViews()
        addConstraints()
        
        setupDismissKeyboardGesture()
        
        loginView.onLoginTapped = {[weak self] username, password in
            guard let self else { return }
            onLogin?(username, password)
        }
    }
    
    private func addSubViews() {
        view.addSubview(loginView)
    }
    
    private func addConstraints() {
        loginView.snp.makeConstraints { make in
            make.edges.equalTo(view.safeAreaLayoutGuide).inset(16)
        }
    }
}
