//
//  VaccinationAppointment.swift
//  Veterinary Clinic Appointment Managment
//
//  Created by Daisy on 6/11/26.
//

import Foundation

class VaccinationAppointment: Appointment {
    private(set) var vaccineName: String
    private(set) var vaccineFee: Double
    
    init(id: String, petName: String, ownerName: String, scheduledDate: String, vaccineName: String, vaccineFee: Double) {
        self.vaccineName = vaccineName
        self.vaccineFee = vaccineFee
        super.init(id: id, petName: petName, ownerName: ownerName, scheduledDate: scheduledDate)
    }
    
    override func getAppointmentType() -> String {
        return "Vaccination"
    }
    
    override func getDetails() -> String {
        return "Vaccine Administered: \(vaccineName)"
    }
    
    override func calculateCharges() -> Double {
        return vaccineFee
    }
}
