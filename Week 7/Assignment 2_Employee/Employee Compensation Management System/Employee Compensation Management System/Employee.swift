//
//  Employee.swift
//  Employee Compensation Management System
//
//  Created by Daisy on 6/11/26.
//

import Foundation

class Employee: Identifiable {
    let id: String
    private(set) var name: String
    private(set) var department: String
    private(set) var isPaymentApproved: Bool = false
    
    init(id: String, name: String, department: String) {
        self.id = id
        self.name = name
        self.department = department
    }
    
    // Getters
    func getId() -> String { return id }
    func getName() -> String { return name }
    func getDepartment() -> String { return department }
    func checkIsApproved() -> Bool { return isPaymentApproved }
    
    // CHeck the validation before fixing
    func validateModification() throws {
        if isPaymentApproved {
            throw PayrollError.operationRejected(reason: "Error: Payment has been approved. Payroll data cannot be edited.!")
        }
    }
    
    // Payment approval
    func approvePayment() {
        self.isPaymentApproved = true
    }
    
    // Override
    func calculateMonthlyPay() -> Double {
        return 0.0
    }
    
    func getEmploymentType() -> String {
        return "Nhân viên chung"
    }
}

enum PayrollError: Error, LocalizedError {
    case operationRejected(reason: String)
    
    var errorDescription: String? {
        switch self {
        case .operationRejected(let reason):
            return reason
        }
    }
}
