//
//  ContentView.swift
//  Veterinary Clinic Appointment Managment
//
//  Created by Daisy on 6/11/26.
//

import SwiftUI

struct ContentView: View {
    // Sample Data
    @State private var apt1 = RoutineConsultation(
        id: "APT001", petName: "Lu (Dog)", ownerName: "Van Ly",
        scheduledDate: "2026-11-08 09:30", consultationFee: 250000
    )
    
    @State private var apt2 = VaccinationAppointment(
        id: "APT002", petName: "Lucy (Cat)", ownerName: "Stella",
        scheduledDate: "2026-11-08 10:30", vaccineName: "Rabies Booster", vaccineFee: 400000
    )
    
    @State private var apt3 = EmergencyAppointment(
        id: "APT003", petName: "Bunny (Rabbit)", ownerName: "Yen Nhi",
        scheduledDate: "2026-11-08 11:00", baseFee: 500000, urgencySurcharge: 300000
    )

    // UI State & Alerts
    @State private var alertMessage: String = ""
    @State private var showAlert: Bool = false
    @State private var uiRefreshTrigger: Bool = false

    var body: some View {
        NavigationStack {
            List {
                Section(header: Text("Veterinary Appointments")) {
                    AppointmentRow(appointment: apt1) {
                        Button("Check-in") {
                            handleCheckIn(apt1)
                        }
                        .buttonStyle(.bordered)
                    }
                    
                    AppointmentRow(appointment: apt2) {
                        Button("Check-in") {
                            handleCheckIn(apt2)
                        }
                        .buttonStyle(.bordered)
                    }
                    
                    AppointmentRow(appointment: apt3) {
                        Button("Check-in") {
                            handleCheckIn(apt3)
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.red)
                    }
                }
                
                // VALIDATION TESTING SECTION
                Section(header: Text("Validation Testing")) {
                    Button(apt1.isCancelled ? "Uncancel APT001" : "Cancel APT001") {
                        do {
                            try apt1.cancelAppointment()
                            uiRefreshTrigger.toggle()
                        } catch { showError(error) }
                    }
                    .foregroundColor(apt1.isCancelled ? .green : .red)
                    
                    Button("Mark APT002 as Completed") {
                        do {
                            try apt2.completeAppointment()
                            uiRefreshTrigger.toggle()
                        } catch { showError(error) }
                    }
                    
                    Text("Test Guide: Cancel APT001 or complete APT002, then try clicking their 'Check-in' button above to test error rejection.")
                        .font(.caption2)
                        .foregroundColor(.gray)
                }
            }
            .id(uiRefreshTrigger)
            .navigationTitle("Veterinary Clinic")
            .alert("Operation Rejected", isPresented: $showAlert) {
                Button("Understood", role: .cancel) { }
            } message: {
                Text(alertMessage)
            }
        }
    }
    
    private func handleCheckIn(_ apt: Appointment) {
        do {
            try apt.validateAction()
            alertMessage = "Success: Check-in completed for \(apt.petName)!"
            showAlert = true
        } catch {
            showError(error)
        }
    }
    
    private func showError(_ error: Error) {
        alertMessage = error.localizedDescription
        showAlert = true
    }
}

// Reusable Row Component
struct AppointmentRow<ActionView: View>: View {
    let appointment: Appointment
    let actionView: ActionView
    
    init(appointment: Appointment, @ViewBuilder actionView: () -> ActionView) {
        self.appointment = appointment
        self.actionView = actionView()
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(appointment.petName).font(.headline)
                Spacer()
                Text(appointment.getAppointmentType())
                    .font(.caption2)
                    .padding(4)
                    .background(Color.teal.opacity(0.2))
                    .cornerRadius(4)
            }
            
            Text("ID: \(appointment.id) | Owner: \(appointment.ownerName)")
                .font(.caption)
                .foregroundColor(.secondary)
            
            Text("Date: \(appointment.scheduledDate) | Status: \(getStatusText())")
                .font(.caption)
                .foregroundColor(getStatusColor())
            
            Text("Details: \(appointment.getDetails())")
                .font(.caption2)
                .foregroundColor(.gray)
            
            HStack {
                Text("Estimated Fee: \(Int(appointment.calculateCharges())) VND")
                    .font(.subheadline).bold()
                    .foregroundColor(.green)
                Spacer()
                actionView
            }
            .padding(.top, 4)
        }
        .padding(.vertical, 4)
    }
    
    private func getStatusText() -> String {
        if appointment.isCancelled { return "Cancelled" }
        if appointment.isCompleted { return "Completed" }
        return "Confirmed"
    }
    
    private func getStatusColor() -> Color {
        if appointment.isCancelled { return .red }
        if appointment.isCompleted { return .blue }
        return .green
    }
}

#Preview {
    ContentView()
}
