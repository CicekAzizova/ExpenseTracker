//
//  RootViewController.swift
//  ExpenseTrackerHomeWork
//
//  Created by Cicek on 30.07.26.
//
import UIKit

final class RootViewController: UIViewController {
    
    private var currentController: UIViewController?
    private let keychain = Keychainwrapper()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        checkLogin()
    }
    
    private func checkLogin() {
        
        do {
            let token = try keychain.readToken()
            token == nil ? showLogin() : showMainApp()
        } catch  {
            showLogin()
        }
        
    }
    private func showLogin() {
        let loginViewController = LoginViewController()
        loginViewController.onLogin = {[weak self] username,password in
            guard let self else { return }
            login(username: username, pasword: password)
        }
        replaceCurrentController(with: loginViewController)
    }
    
    private func showMainApp() {
        let tabBarController = TabBarController()
        tabBarController.onLogout = {[weak self] in
            guard let self else { return }
            logout()
        }
        replaceCurrentController(with: tabBarController)
    }
    
    private func login(username: String, pasword: String) {
        guard !username.trimmingCharacters(in: .whitespaces).isEmpty,
              !pasword.trimmingCharacters(in: .whitespaces).isEmpty else {
              showAlert(title: "Error", message: "Please fill in both fields.")
            return
        }
        do {
            if let savedUser = try keychain.readUserInfo() {
                guard username == savedUser.username,
                      pasword == savedUser.password else {
                    showAlert(title: "Error", message: " Incorrect username or password.")
                    return
                }
            }else {
                try keychain.saveUserInfo(username: username, password: pasword)
            }
            
            let token = UUID().uuidString
            try keychain.saveToken(_token: token)
            showMainApp()
        } catch  {
            showAlert(title: "Login error", message: error.localizedDescription)
        }
        
    }
    
    private func logout() {
        do {
            try keychain.deleteToken()
            showLogin()
        } catch  {
            showAlert(title: "Login error", message: error.localizedDescription)
        }
    }
    
    private func replaceCurrentController(with controller: UIViewController) {
        currentController?.willMove(toParent: nil)
        currentController?.view.removeFromSuperview()
        currentController?.removeFromParent()
        
        addChild(controller)
        controller.view.frame = view.bounds
        controller.view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.addSubview(controller.view)
        controller.didMove(toParent: self)
        currentController = controller
        
    }
}
