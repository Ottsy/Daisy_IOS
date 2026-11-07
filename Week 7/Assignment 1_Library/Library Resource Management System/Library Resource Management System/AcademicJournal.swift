//
//  AcademicJournal.swift
//  Library Resource Management System
//
//  Created by Daisy on 6/11/26.
//

import Foundation

class AcademicJournal: LibraryResource {
    let volume: Int
    let issue: Int
    let isLibraryOnly: Bool
    
    init(id: String, title: String, creator: String, year: Int, volume: Int, issue: Int, isLibraryOnly: Bool) {
        self.volume = volume
        self.issue = issue
        self.isLibraryOnly = isLibraryOnly
        super.init(id: id, title: title, creator: creator, year: year)
    }
    
    override func getResourceType() -> String {
        return "Academic Journal"
    }
    
    // Overridden Encapsulation & Validation Guard
    override func canBeBorrowed() -> (allowed: Bool, reason: String) {
        if isLibraryOnly {
            return (false, "REJECTED: Restricted journal. In-library reference only.")
        }
        return super.canBeBorrowed()
    }
    
    override func calculateBorrowingFee(daysLate: Int = 0) -> Double {
        return isLibraryOnly ? 0.0 : Double(daysLate) * 15000.0
    }
}
