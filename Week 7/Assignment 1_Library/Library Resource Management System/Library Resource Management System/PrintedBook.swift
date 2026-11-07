//
//  PrintedBook.swift
//  Library Resource Management System
//
//  Created by Daisy on 6/11/26.
//

import Foundation

class PrintedBook: LibraryResource {
    let isbn: String
    let borrowPeriodDays: Int
    let depositFee: Double
    
    init(id: String, title: String, creator: String, year: Int, isbn: String, borrowPeriodDays: Int, depositFee: Double) {
        self.isbn = isbn
        self.borrowPeriodDays = borrowPeriodDays
        self.depositFee = depositFee
        super.init(id: id, title: title, creator: creator, year: year)
    }
    
    override func getResourceType() -> String {
        return "Printed Book"
    }
    
    override func calculateBorrowingFee(daysLate: Int = 0) -> Double {
        let latePenalty = Double(daysLate) * 10000.0 // 10,000 VND per day late
        return depositFee + latePenalty
    }
}
