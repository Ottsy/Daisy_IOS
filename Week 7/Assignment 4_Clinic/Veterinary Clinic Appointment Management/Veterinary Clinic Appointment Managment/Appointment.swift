//
//  Appointment.swift
//  Veterinary Clinic Appointment Managment
//
//  Created by Daisy on 6/11/26.
//

import Foundation

class Appointment: Identifiable {
    let id: String
    let petName: String
    let ownerName: String
    let scheduledDate: String
    
    // Encapsulated status flags
    private(set) var isCancelled: Bool = false
    private(set) var isCompleted: Bool = false
    
    init(id: String, petName: String, ownerName: String, scheduledDate: String) {
        self.id = id
        self.petName = petName
        self.ownerName = ownerName
        self.scheduledDate = scheduledDate
    }
    
    // Mutating actions via validation methods
    func cancelAppointment() throws {
        if isCompleted {
            throw AppointmentError.operationRejected("Rejected: Completed visits cannot be cancelled.")
        }
        isCancelled = true
    }
    
    func completeAppointment() throws {
        if isCancelled {
            throw AppointmentError.operationRejected("Rejected: Cancelled appointments cannot be completed.")
        }
        isCompleted = true
    }
    
    func validateAction() throws {
        if isCancelled {
            throw AppointmentError.operationRejected("Rejected: This appointment is cancelled. Check-in is not allowed.")
        }
        if isCompleted {
            throw AppointmentError.operationRejected("Rejected: This visit is already completed. Modifications are locked.")
        }
    }
    
    // Polymorphic stubs
    func calculateCharges() -> Double { return 0.0 }
    func getAppointmentType() -> String { return "General Appointment" }
    func getDetails() -> String { return "Standard clinic visit." }
}

enum AppointmentError: Error, LocalizedError {
    case operationRejected(String)
    var errorDescription: String? {
        switch self {
        case .operationRejected(let message): return message
        }
    }
}
