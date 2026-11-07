//
//  PTMembership.swift
//  Fitness Center Membership Management System
//
//  Created by Daisy on 6/11/26.
//

import Foundation

class PTMembership: FitnessMembership {
    private(set) var baseFee: Double
    private(set) var sessionsRemaining: Int
    private(set) var sessionRate: Double
    
    init(id: String, memberName: String, baseFee: Double, sessionsRemaining: Int, sessionRate: Double) {
        self.baseFee = baseFee
        self.sessionsRemaining = sessionsRemaining
        self.sessionRate = sessionRate
        super.init(id: id, memberName: memberName)
    }
    
    func usePTSession() throws {
        try validateCheckIn()
        guard sessionsRemaining > 0 else {
            throw MembershipError.operationRejected("Rejected: No PT sessions remaining! Balance cannot be negative.")
        }
        sessionsRemaining -= 1
    }
    
    func buyMoreSessions(count: Int) {
        sessionsRemaining += count
    }
    
    override func getPlanName() -> String { return "Personal Training (PT)" }
    override func getBenefits() -> String { return "1-on-1 coaching with a certified trainer." }
    
    override func calculateCharges() -> Double {
        return baseFee + (Double(sessionsRemaining) * sessionRate)
    }
}
