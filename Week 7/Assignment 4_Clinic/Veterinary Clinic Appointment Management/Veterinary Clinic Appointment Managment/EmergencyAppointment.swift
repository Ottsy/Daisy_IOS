//
//  EmergencyAppointment.swift
//  Veterinary Clinic Appointment Managment
//
//  Created by Daisy on 6/11/26.
//

import Foundation

class EmergencyAppointment: Appointment {
    private(set) var baseFee: Double
    private(set) var urgencySurcharge: Double
    
    init(id: String, petName: String, ownerName: String, scheduledDate: String, baseFee: Double, urgencySurcharge: Double) {
        self.baseFee = baseFee
        self.urgencySurcharge = urgencySurcharge
        super.init(id: id, petName: petName, ownerName: ownerName, scheduledDate: scheduledDate)
    }
    
    override func getAppointmentType() -> String {
        return "Emergency"
    }
    
    override func getDetails() -> String {
        return "Priority triage and immediate critical care."
    }
    
    override func calculateCharges() -> Double {
        return baseFee + urgencySurcharge
    }
}
