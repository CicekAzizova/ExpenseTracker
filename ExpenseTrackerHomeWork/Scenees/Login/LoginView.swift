//
//  LoginView.swift
//  ExpenseTrackerHomeWork
//
//  Created by Cicek on 30.07.26.
//

import UIKit
import SnapKit

final class LoginView: UIView {
    
    var onLoginTapped: ((String, String) -> Void)?
    
    private let userNameTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Enter username"
        tf.keyboardType = .default
        tf.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 0))
        tf.leftViewMode = .always
        tf.returnKeyType = .next
        tf.borderStyle = .roundedRect
        tf.layer.cornerRadius = 8
        return tf
    }()
    
    private let passwordTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Enter password"
        tf.keyboardType = .default
        tf.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 0))
        tf.leftViewMode = .always
        tf.returnKeyType = .next
        tf.borderStyle = .roundedRect
        tf.layer.cornerRadius = 8
        tf.isSecureTextEntry = true
        return tf
    }()
    
    private lazy var loginButton: UIButton = {
        let button = UIButton()
        button.setTitle("Login", for: .normal)
        button.tintColor = .white
        button.backgroundColor = .systemBlue
        button.layer.cornerRadius = 12
        button.addTarget(
            self,
            action: #selector(onTappedLoginButton),
            for: .touchUpInside
        )
        return button
    }()
    private let stackView: UIStackView = {
        let sv = UIStackView()
        sv.axis = .vertical
        sv.spacing = 12
        return sv
    }()
    
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    private func setupUI() {
        addSubviews()
        addConstraints()
        
        userNameTextField.delegate = self
        passwordTextField.delegate = self
        
        let tapViewGesture = UITapGestureRecognizer(target: self, action: #selector(onViewTapped))
        
        self.addGestureRecognizer(tapViewGesture)
    }
    
    private func addSubviews() {
        self.addSubview(stackView)
        stackView.addArrangedSubview(userNameTextField)
        stackView.addArrangedSubview(passwordTextField)
        stackView.addArrangedSubview(loginButton)
    }
    
    private func addConstraints() {
        stackView.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.horizontalEdges.equalToSuperview()
        }
    }
    
    @objc private func onTappedLoginButton() {
        let username = userNameTextField.text ?? ""
        let password = passwordTextField.text ?? ""
        onLoginTapped?(username, password)
    }
    @objc private func onViewTapped() {
        self.endEditing(true)
    }
}

extension LoginView: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
}
