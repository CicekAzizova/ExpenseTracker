//
//  AddExpenseViewController.swift
//  ExpenseTrackerHomeWork
//
//  Created by Cicek on 30.07.26.
//

import UIKit
import SnapKit

final class AddExpenseViewController: UIViewController {
    
    var onSaveExpense: ((Expense) -> Void)?
    
    private let addExpenseView = AddExpenseView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupUI()
    }
    
    private func setupUI() {
        title = "NewExpense"
        navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .save, target: self, action: #selector(onSaveTapped))
        
        setupDismissKeyboardGesture()
        addSubviews()
        addConstraints()
    }
    
    private func addSubviews() {
        view.addSubview(addExpenseView)
    }
    
    private func addConstraints() {
        addExpenseView.snp.makeConstraints { make in
            make.edges.equalTo(view.safeAreaLayoutGuide)
        }
    }
    
    @objc private func onSaveTapped() {
        guard let newExpense = addExpenseView.makeNewExpense() else {
            showAlert(title: "Save Error", message: "Can not save")
            return }
        onSaveExpense?(newExpense)
        
        navigationController?.popViewController(animated: true)
    }
}
