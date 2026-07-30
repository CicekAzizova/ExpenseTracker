//
//  ViewDissmisKeyboard.swift
//  ExpenseTrackerHomeWork
//
//  Created by Cicek on 31.07.26.
//


import UIKit

extension UIViewController {
    
    func setupDismissKeyboardGesture() {
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        tapGesture.cancelsTouchesInView = false
        view.addGestureRecognizer(tapGesture)
    }
    
    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }
}
