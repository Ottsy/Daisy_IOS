//
//  ContractEmployee.swift
//  Employee Compensation Management System
//
//  Created by Daisy on 6/11/26.
//

import Foundation

class ContractEmployee: Employee {
    private(set) var contractAmount: Double
    private(set) var completedMilestones: Int
    private(set) var ratePerMilestone: Double
    
    init(id: String, name: String, department: String, contractAmount: Double, completedMilestones: Int = 0, ratePerMilestone: Double = 0.0) {
        self.contractAmount = contractAmount
        self.completedMilestones = completedMilestones
        self.ratePerMilestone = ratePerMilestone
        super.init(id: id, name: name, department: department)
    }
    
    override func getEmploymentType() -> String {
        return "Contract"
    }
    
    override func calculateMonthlyPay() -> Double {
        return contractAmount + (Double(completedMilestones) * ratePerMilestone)
    }
    
    func updateMilestones(count: Int) throws {
        try validateModification()
        guard count >= 0 else {
            throw PayrollError.operationRejected(reason: "Error: The number of completed milestones cannot be a negative number!")
        }
        self.completedMilestones = count
    }
}
