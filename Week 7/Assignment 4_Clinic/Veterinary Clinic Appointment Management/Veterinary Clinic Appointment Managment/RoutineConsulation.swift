//
//  RoutineConsulation.swift
//  Veterinary Clinic Appointment Managment
//
//  Created by Daisy on 6/11/26.
//

import Foundation

class RoutineConsultation: Appointment {
    private(set) var consultationFee: Double
    
    init(id: String, petName: String, ownerName: String, scheduledDate: String, consultationFee: Double) {
        self.consultationFee = consultationFee
        super.init(id: id, petName: petName, ownerName: ownerName, scheduledDate: scheduledDate)
    }
    
    override func getAppointmentType() -> String {
        return "Routine Consultation"
    }
    
    override func getDetails() -> String {
        return "General physical examination and health check."
    }
    
    override func calculateCharges() -> Double {
        return consultationFee
    }
}
