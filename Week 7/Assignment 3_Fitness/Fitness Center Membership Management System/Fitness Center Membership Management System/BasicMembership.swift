//
//  BasicMembership.swift
//  Fitness Center Membership Management System
//
//  Created by Daisy on 6/11/26.
//

import Foundation

class BasicMembership: FitnessMembership {
    private(set) var monthlyFee: Double
    
    init(id: String, memberName: String, monthlyFee: Double) {
        self.monthlyFee = monthlyFee
        super.init(id: id, memberName: memberName)
    }
    
    override func getPlanName() -> String { return "Basic Plan" }
    override func getBenefits() -> String { return "General workout area access during standard hours." }
    override func calculateCharges() -> Double { return monthlyFee }
}
