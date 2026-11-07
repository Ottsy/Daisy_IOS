//
//  PartTimeEmployee.swift
//  Employee Compensation Management System
//
//  Created by Daisy on 6/11/26.
//

import Foundation

class PartTimeEmployee: Employee {
    private(set) var hoursWorked: Double
    private(set) var hourlyRate: Double
    
    init(id: String, name: String, department: String, hoursWorked: Double, hourlyRate: Double) {
        self.hoursWorked = hoursWorked > 0 ? hoursWorked : 0
        self.hourlyRate = hourlyRate
        super.init(id: id, name: name, department: department)
    }
    
    override func getEmploymentType() -> String {
        return "Part-time"
    }
    
    override func calculateMonthlyPay() -> Double {
        return hoursWorked * hourlyRate
    }
    
    // Update the hour-worked having negative Validate
    func updateHoursWorked(newHours: Double) throws {
        try validateModification()
        guard newHours >= 0 else {
            throw PayrollError.operationRejected(reason: "Error: The number of working hours cannot be negative (\(newHours) hours)!")
        }
        self.hoursWorked = newHours
    }
}
