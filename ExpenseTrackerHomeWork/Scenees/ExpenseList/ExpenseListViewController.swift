//
//  Untitled.swift
//  ExpenseTrackerHomeWork
//
//  Created by Cicek on 30.07.26.
//

import UIKit
import SnapKit

final class ExpenseListViewController: UIViewController {
    
    var expenses: [Expense] = []
    
    private let expenseTableView = UITableView()
    
    private var expenseFileUrl: URL{
        let documentFolder = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        return documentFolder.appendingPathComponent("expense.json")
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupUI()
        loadExpense()
    }
    
    private func setupUI() {
        addSubviews()
        addConstraints()
        
        navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .add, target: self, action: #selector(onAddTapped))
        expenseTableView.rowHeight = UITableView.automaticDimension
        expenseTableView.estimatedRowHeight = 100
        expenseTableView.dataSource = self
        expenseTableView.delegate = self
        
        expenseTableView.register(ExpenseListCell.self, forCellReuseIdentifier: ExpenseListCell.identifier)
    }
    
    private func addSubviews() {
        view.addSubview(expenseTableView)
    }
    
    private func addConstraints() {
        expenseTableView.snp.makeConstraints { make in
            make.edges.equalTo(view.safeAreaLayoutGuide)
        }
    }
    
    @objc private func onAddTapped() {
        let addExpenseVc = AddExpenseViewController()
        addExpenseVc.onSaveExpense = {[weak self] newExpense in
            guard let self else { return }
            expenses.append(newExpense)
            saveExpense()
            expenseTableView.reloadData()
            expensesEmpty()
            
            
        }
        navigationController?.pushViewController(addExpenseVc, animated: true)
    }
    
    private func loadExpense() {
        guard FileManager.default.fileExists(atPath: expenseFileUrl.path) else {
            expensesEmpty()
            return }
        do {
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .iso8601
            let data = try Data(contentsOf: expenseFileUrl)
            expenses = try decoder.decode([Expense].self, from: data)
            expenseTableView.reloadData()
            expensesEmpty()
        } catch  {
            showAlert(title: "Load Error", message: "Can not loading")
        }
        
    }
    
    private func saveExpense() {
        do {
            let encoder = JSONEncoder()
            encoder.outputFormatting = .prettyPrinted
            encoder.dateEncodingStrategy = .iso8601
           let data = try encoder.encode(expenses)
            try data.write(to: expenseFileUrl, options: .atomic)
        } catch  {
            showAlert(title: "Save Error", message: "Can not save")
        }
    }
    
    private func expensesEmpty() {
        if expenses.isEmpty {
            let label = UILabel()
            label.text = "Hələ xərc yoxdur"
            label.font = .systemFont(ofSize: 22, weight: .medium)
            label.textColor = .secondaryLabel
            label.textAlignment = .center
            expenseTableView.backgroundView = label
        }else {
            expenseTableView.backgroundView = nil
        }
    }
}

//MARK: UITableViewDataSource   
extension ExpenseListViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return expenses.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = expenseTableView.dequeueReusableCell(withIdentifier: ExpenseListCell.identifier, for: indexPath) as? ExpenseListCell
        guard let cell else { return UITableViewCell() }
        let selectExpense = expenses[indexPath.row]
        cell.configure(with: selectExpense)
        return cell
    }
}

//MARK: UITableViewDelegate

extension ExpenseListViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        let delete  = UIContextualAction(style: .destructive, title: "Delete") { [weak self] _, _, completion in
            guard let self else { return }
            expenses.remove(at: indexPath.row)
            saveExpense()
            expenseTableView.deleteRows(at: [indexPath], with: .automatic)
            expensesEmpty()
            completion(true)
            
        }
        return UISwipeActionsConfiguration(actions: [delete])
    }
}

