//
//  FitnessMembership.swift
//  Fitness Center Membership Management System
//
//  Created by Daisy on 6/11/26.
//

import Foundation

class FitnessMembership: Identifiable {
    let id: String
    private(set) var memberName: String
    private(set) var activationDate: Date
    private(set) var isSuspended: Bool = false
    
    init(id: String, memberName: String) {
        self.id = id
        self.memberName = memberName
        self.activationDate = Date()
    }
    
    // Encapsulation: UI calls this method instead of mutating the property directly
    func toggleSuspension() {
        isSuspended.toggle()
    }
    
    // Validation check before allowing service usage
    func validateCheckIn() throws {
        if isSuspended {
            throw MembershipError.operationRejected("Rejected: Your membership is currently suspended!")
        }
    }
    
    // Base Check-in method
    func checkIn() throws {
        try validateCheckIn()
    }
    
    // Polymorphic methods intended to be overridden
    func calculateCharges() -> Double { return 0.0 }
    func getPlanName() -> String { return "Standard Membership" }
    func getBenefits() -> String { return "General facility access." }
}

enum MembershipError: Error, LocalizedError {
    case operationRejected(String)
    var errorDescription: String? {
        switch self {
        case .operationRejected(let msg): return msg
        }
    }
}
