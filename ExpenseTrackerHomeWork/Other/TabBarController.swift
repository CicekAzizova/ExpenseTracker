//
//  TabBarController.swift
//  ExpenseTrackerHomeWork
//
//  Created by Cicek on 31.07.26.
//

import UIKit

final class TabBarController: UITabBarController {
    
    private let settingsVC = SettingsViewController()
    
    var onLogout: (() -> Void)?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        settingsVC.onLogoutTapped = {[weak self] in
            guard let self else { return }
            onLogout?()
        }
        
        let navExpenseListVC = UINavigationController(rootViewController: ExpenseListViewController())
        
        let navSettingsVC = UINavigationController(rootViewController: settingsVC)
        
        navExpenseListVC.tabBarItem =  UITabBarItem(
            title: "Expenses",
            image: UIImage(systemName: "list.clipboard"),
            selectedImage: UIImage(systemName: "list.clipboard.fill")
        )
        
        navSettingsVC.tabBarItem =  UITabBarItem(
            title: "Settings",
            image: UIImage(systemName: "gearshape"),
            selectedImage: UIImage(systemName: "gearshape.fill")
        )
        
        viewControllers = [navExpenseListVC, navSettingsVC]
        
    }
}
