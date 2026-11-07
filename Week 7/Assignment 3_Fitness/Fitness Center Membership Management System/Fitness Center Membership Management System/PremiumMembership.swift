//
//  PremiumMembership.swift
//  Fitness Center Membership Management System
//
//  Created by Daisy on 6/11/26.
//

import Foundation

class PremiumMembership: FitnessMembership {
    private(set) var monthlyFee: Double
    private(set) var maxGroupClasses: Int
    private(set) var usedGroupClasses: Int = 0
    
    init(id: String, memberName: String, monthlyFee: Double, maxGroupClasses: Int) {
        self.monthlyFee = monthlyFee
        self.maxGroupClasses = maxGroupClasses
        super.init(id: id, memberName: memberName)
    }
    
    func attendGroupClass() throws {
        try validateCheckIn()
        guard usedGroupClasses < maxGroupClasses else {
            throw MembershipError.operationRejected("Rejected: Monthly group class limit reached (\(maxGroupClasses)/\(maxGroupClasses)).")
        }
        usedGroupClasses += 1
    }
    
    override func getPlanName() -> String { return "Premium Plan" }
    override func getBenefits() -> String { return "Extended hours + \(maxGroupClasses) group classes/month." }
    override func calculateCharges() -> Double { return monthlyFee }
}
