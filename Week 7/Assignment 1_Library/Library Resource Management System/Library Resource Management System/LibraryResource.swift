//
//  LibraryResource.swift
//  Library Resource Management System
//
//  Created by Daisy on 6/11/26.
//

import Foundation

class LibraryResource: Identifiable {
    let id: String
    let title: String
    let creator: String
    let year: Int
    
    // Encapsulated state (protected from direct UI mutation)
    private(set) var isBorrowed: Bool = false
    
    init(id: String, title: String, creator: String, year: Int) {
        self.id = id
        self.title = title
        self.creator = creator
        self.year = year
    }
    
    // Getters
    func getTitle() -> String { return title }
    func getCreator() -> String { return creator }
    func getYear() -> Int { return year }
    func checkIsBorrowed() -> Bool { return isBorrowed }
    
    // Overridable Validation
    func canBeBorrowed() -> (allowed: Bool, reason: String) {
        if isBorrowed {
            return (false, "This resource is already borrowed and unavailable.")
        }
        return (true, "Available for checkout.")
    }
    
    // Encapsulated Mutating Operations
    func borrowResource() throws {
        let status = canBeBorrowed()
        guard status.allowed else {
            throw LibraryError.operationRejected(reason: status.reason)
        }
        isBorrowed = true
    }
    
    func returnResource() throws {
        guard isBorrowed else {
            throw LibraryError.operationRejected(reason: "This item is not currently checked out.")
        }
        isBorrowed = false
    }
    
    // Overridable Polymorphic Fee Calculation
    func calculateBorrowingFee(daysLate: Int = 0) -> Double {
        return Double(daysLate) * 5000.0 // Base late fee rate per day
    }
    
    func getResourceType() -> String {
        return "General Resource"
    }
}

enum LibraryError: Error, LocalizedError {
    case operationRejected(reason: String)
    
    var errorDescription: String? {
        switch self {
        case .operationRejected(let reason):
            return reason
        }
    }
}
