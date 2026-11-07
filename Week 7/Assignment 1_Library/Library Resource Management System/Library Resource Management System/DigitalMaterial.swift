//
//  DigitalMaterial.swift
//  Library Resource Management System
//
//  Created by Daisy on 6/11/26.
//

import Foundation

class DigitalMaterial: LibraryResource {
    let accessUrl: String
    let maxUsers: Int
    private(set) var activeUsers: Int
    
    init(id: String, title: String, creator: String, year: Int, accessUrl: String, maxUsers: Int, activeUsers: Int = 0) {
        self.accessUrl = accessUrl
        self.maxUsers = maxUsers
        self.activeUsers = activeUsers
        super.init(id: id, title: title, creator: creator, year: year)
    }
    
    override func getResourceType() -> String {
        return "Digital Material"
    }
    
    override func canBeBorrowed() -> (allowed: Bool, reason: String) {
        if activeUsers >= maxUsers {
            return (false, "REJECTED: Maximum simultaneous user capacity (\(maxUsers)/\(maxUsers)) reached.")
        }
        return (true, "Access Granted.")
    }
    
    override func borrowResource() throws {
        let status = canBeBorrowed()
        guard status.allowed else {
            throw LibraryError.operationRejected(reason: status.reason)
        }
        activeUsers += 1
    }
    
    override func returnResource() throws {
        guard activeUsers > 0 else {
            throw LibraryError.operationRejected(reason: "No active user sessions to end.")
        }
        activeUsers -= 1
    }
    
    override func calculateBorrowingFee(daysLate: Int = 0) -> Double {
        return 50000.0 // Fixed monthly platform licensing access fee
    }
}
