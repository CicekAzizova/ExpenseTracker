//
//  ExpenseListCell.swift
//  ExpenseTrackerHomeWork
//
//  Created by Cicek on 30.07.26.
//

import UIKit
import SnapKit

final class ExpenseListCell: UITableViewCell {
    
    static let identifier = "ExpenseListCell"
    
    private let titleLabel: UILabel = {
        let lbl = UILabel()
        lbl.font = .systemFont(ofSize: 24,weight: .semibold)
        lbl.textColor = .label
        return lbl
    }()
    
    private let categoryLabel: UILabel = {
        let lbl = UILabel()
        lbl.font = .systemFont(ofSize: 16,weight: .regular)
        lbl.textColor = .secondaryLabel
        return lbl
    }()
    
    private let amountLabel: UILabel = {
        let lbl = UILabel()
        lbl.font = .systemFont(ofSize: 24,weight: .regular)
        return lbl
    }()
    
    private let dateLabel: UILabel = {
        let lbl = UILabel()
        lbl.font = .systemFont(ofSize: 16,weight: .regular)
        return lbl
    }()
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    private func setupUI() {
        addSubViews()
        addConstraints()
    }
    
    private func addSubViews() {
        contentView.addSubview(titleLabel)
        contentView.addSubview(categoryLabel)
        contentView.addSubview(amountLabel)
        contentView.addSubview(dateLabel)
    }
    
    func configure(with expence: Expense) {
        titleLabel.text = expence.title
        categoryLabel.text = expence.category
        amountLabel.text = String(expence.amount)
        dateLabel.text = expence.createdAt.formatted(date: .abbreviated, time: .shortened)
    }
    
    private func addConstraints() {
        titleLabel.snp.makeConstraints { make in
            make.top.leading.equalToSuperview().offset(16)
        }
        
        categoryLabel.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(16)
            make.leading.bottom.equalToSuperview().inset(16)
        }
        
        amountLabel.snp.makeConstraints { make in
            make.top.trailing.equalToSuperview().inset(16)
        }
        
        dateLabel.snp.makeConstraints { make in
            make.top.equalTo(amountLabel.snp.bottom).offset(16)
            make.trailing.bottom.equalToSuperview().inset(16)
            
        }
    }
}
