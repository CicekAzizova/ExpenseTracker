//
//  Untitled 2.swift
//  ExpenseTrackerHomeWork
//
//  Created by Cicek on 30.07.26.
//

import UIKit
import SnapKit

final class AddExpenseView: UIView {
    
    private let titleTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Expence name"
        tf.keyboardType = .default
        tf.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 0))
        tf.leftViewMode = .always
        tf.returnKeyType = .next
        tf.borderStyle = .roundedRect
        tf.layer.cornerRadius = 8
        return tf
    }()
    
    private let categoryTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Category"
        tf.keyboardType = .default
        tf.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 0))
        tf.leftViewMode = .always
        tf.returnKeyType = .next
        tf.borderStyle = .roundedRect
        tf.layer.cornerRadius = 8
        return tf
    }()
    
    private let amountTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Amount"
        tf.keyboardType = .decimalPad
        tf.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 0))
        tf.leftViewMode = .always
        tf.returnKeyType = .next
        tf.borderStyle = .roundedRect
        tf.layer.cornerRadius = 8
        return tf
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
      
        titleTextField.delegate = self
        categoryTextField.delegate = self
        amountTextField.delegate = self
    }
    
    func makeNewExpense() -> Expense? {
        
        guard let title = titleTextField.text,
              !title.trimmingCharacters(in: .whitespaces).isEmpty else { return nil }
        
        guard let category = categoryTextField.text,
              !category.trimmingCharacters(in: .whitespaces).isEmpty else { return nil}
        guard let amountText = amountTextField.text,
              !amountText.trimmingCharacters(in: .whitespaces).isEmpty,
                let amount = Double(amountText.replacingOccurrences(of: ",", with: ".")),
              amount > 0 else { return nil}
        
        let newExpense = Expense(
            id: UUID(),
            title: title,
            category: category,
            amount: amount,
            createdAt: Date()
        )
        return newExpense
    }
    
    private func addSubviews() {
        self.addSubview(stackView)
        stackView.addArrangedSubview(titleTextField)
        stackView.addArrangedSubview(categoryTextField)
        stackView.addArrangedSubview(amountTextField)
    }
    
    private func addConstraints() {
        stackView.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(16)
            make.horizontalEdges.equalToSuperview().inset(16)
            
        }
    }
}

extension AddExpenseView: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
}
