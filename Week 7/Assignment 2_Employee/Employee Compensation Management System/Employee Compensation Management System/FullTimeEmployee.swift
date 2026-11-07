//
//  FullTimeEmployee.swift
//  Employee Compensation Management System
//
//  Created by Daisy on 6/11/26.
//

import Foundation

class FullTimeEmployee: Employee {
    private(set) var baseSalary: Double
    private(set) var allowance: Double
    private(set) var bonus: Double
    
    init(id: String, name: String, department: String, baseSalary: Double, allowance: Double = 0.0, bonus: Double = 0.0) {
        self.baseSalary = baseSalary
        self.allowance = allowance
        self.bonus = bonus
        super.init(id: id, name: name, department: department)
    }
    
    override func getEmploymentType() -> String {
        return "Full time"
    }
    
    override func calculateMonthlyPay() -> Double {
        return baseSalary + allowance + bonus
    }
    
    func updateBonus(newBonus: Double) throws {
        try validateModification()
        guard newBonus >= 0 else {
            throw PayrollError.operationRejected(reason: "Error: The bonus amount cannot be a negative number.!")
        }
        self.bonus = newBonus
    }
}
