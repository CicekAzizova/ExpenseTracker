//
//  Expense.swift
//  ExpenseTrackerHomeWork
//
//  Created by Cicek on 30.07.26.
//

import Foundation

struct Expense: Codable {
    let id: UUID
    let title: String
    let category: String
    let amount: Double
    let createdAt: Date
    
    enum CodingKeys: String, CodingKey {
        case id, title, category, amount
        case createdAt = "created_at"
    }
}
