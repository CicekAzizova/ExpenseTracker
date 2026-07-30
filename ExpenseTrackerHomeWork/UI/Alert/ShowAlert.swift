//
//  ShowAlert.swift
//  ExpenseTrackerHomeWork
//
//  Created by Cicek on 30.07.26.
//
import UIKit

extension UIViewController {
    func showAlert (title: String, message: String) {
        let alert = UIAlertController(
            title: title,
            message: message,
            preferredStyle: .alert
        )
        let okButton = UIAlertAction(title: "Ok", style: .cancel)
        
        alert.addAction(okButton)
        present(alert, animated: true)
    }
}
