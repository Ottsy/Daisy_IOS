//
//  ContentView.swift
//  Employee Compensation Management System
//
//  Created by Daisy on 6/11/26.
//



import SwiftUI

struct ContentView: View {
    // Khởi tạo dữ liệu mẫu
    @State private var empFullTime = FullTimeEmployee(
        id: "FT001", name: "Van Ly", department: "Software improvement",
        baseSalary: 20000000, allowance: 2000000, bonus: 3000000
    )
    
    @State private var empPartTime = PartTimeEmployee(
        id: "PT001", name: "Stella", department: "Technical Support",
        hoursWorked: 80, hourlyRate: 100000
    )
    
    @State private var empContractApproved = ContractEmployee(
        id: "CT001", name: "Yen Nhi", department: "Design UI/UX",
        contractAmount: 15000000, completedMilestones: 2, ratePerMilestone: 2500000
    )

    // State: checking
    @State private var partTimeHoursInput: String = ""
    
    // State: Alert rejection
    @State private var alertErrorMessage: String = ""
    @State private var showAlert: Bool = false
    
    // State: Force UI to refresh when class properties change
    @State private var uiRefreshTrigger: Bool = false

    var body: some View {
        NavigationStack {
            List {
                // Employee list
                Section(header: Text("Monthly Employee Payment")) {
                    EmployeeRowView(
                        employee: empFullTime,
                        onApprove: {
                            empFullTime.approvePayment()
                            uiRefreshTrigger.toggle()
                        }
                    )
                    
                    EmployeeRowView(
                        employee: empPartTime,
                        onApprove: {
                            empPartTime.approvePayment()
                            uiRefreshTrigger.toggle()
                        }
                    )
                    
                    EmployeeRowView(
                        employee: empContractApproved,
                        onApprove: {
                            empContractApproved.approvePayment()
                            uiRefreshTrigger.toggle()
                        }
                    )
                }
                
                // TESTING ACTIONS
                Section(header: Text("Validation Test")) {
                    
                    // 1. Update valid hour-work for Part-time
                    VStack(alignment: .leading, spacing: 8) {
                        Text("1. Try to update hour_work (PT001):")
                            .font(.subheadline).bold()
                        
                        HStack {
                            TextField("Enter hours", text: $partTimeHoursInput)
                                .textFieldStyle(.roundedBorder)
                                //.keyboardType(.decimalPad)
                            
                            Button("Update") {
                                applyHoursUpdate()
                            }
                            .buttonStyle(.borderedProminent)
                        }
                    }
                    .padding(.vertical, 4)
                    
                    // 2. Try editing an approved payment (CT001)
                    VStack(alignment: .leading, spacing: 8) {
                        Text("2. Try editing an Approved Payment (CT001):")
                            .font(.subheadline).bold()
                        
                        Button("Try to edit Milestone (Rejected)") {
                            tryModifyApprovedEmployee()
                        }
                        .buttonStyle(.bordered)
                        .tint(.red)
                    }
                    .padding(.vertical, 4)
                }
            }
            //.id(uiRefreshTrigger) // Attaching ID forces the List to redraw when triggered
            .navigationTitle("Salary management")
            .onAppear {
                // Pre-approve for contract-based employees to facilitate error testing
                empContractApproved.approvePayment()
            }
            .alert("Rejected Action", isPresented: $showAlert) {
                Button("Understood", role: .cancel) { }
            } message: {
                Text(alertErrorMessage)
            }
        }
    }

    // Xử lý cập nhật số giờ (Có validate âm)
    private func applyHoursUpdate() {
        guard let hours = Double(partTimeHoursInput) else {
            alertErrorMessage = "Please enter valid number!"
            showAlert = true
            return
        }
        
        do {
            try empPartTime.updateHoursWorked(newHours: hours)
            partTimeHoursInput = ""
            uiRefreshTrigger.toggle() // Trigger screen refresh
        } catch {
            alertErrorMessage = error.localizedDescription
            showAlert = true
        }
    }
    
    // Xử lý intend sửa lương đã duyệt
    private func tryModifyApprovedEmployee() {
        do {
            try empContractApproved.updateMilestones(count: 5)
            uiRefreshTrigger.toggle() // Trigger screen refresh
        } catch {
            alertErrorMessage = error.localizedDescription
            showAlert = true
        }
    }
}

// Subview display
struct EmployeeRowView: View {
    let employee: Employee
    var onApprove: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(employee.getName())
                    .font(.headline)
                Spacer()
                Text(employee.getEmploymentType())
                    .font(.caption2)
                    .padding(4)
                    .background(Color.blue.opacity(0.1))
                    .cornerRadius(4)
            }
            
            Text("ID: \(employee.getId()) | Department: \(employee.getDepartment())")
                .font(.caption)
                .foregroundColor(.secondary)
            
            // Detail
            if let ft = employee as? FullTimeEmployee {
                Text("Base salary: \(Int(ft.baseSalary)) | Bonus: \(Int(ft.bonus)) VND")
                    .font(.caption)
            } else if let pt = employee as? PartTimeEmployee {
                Text("Hours-worked: \(pt.hoursWorked) hrs | Hourly-rate: \(Int(pt.hourlyRate)) VND")
                    .font(.caption)
            } else if let ct = employee as? ContractEmployee {
                Text("Contract: \(Int(ct.contractAmount)) | Milestone: \(ct.completedMilestones)")
                    .font(.caption)
            }
            
            HStack {
                Text("Total salary: \(Int(employee.calculateMonthlyPay())) VND")
                    .font(.subheadline).bold()
                    .foregroundColor(.green)
                
                Spacer()
                
                if employee.checkIsApproved() {
                    Text("Approved")
                        .font(.caption2)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.green.opacity(0.2))
                        .foregroundColor(.green)
                        .cornerRadius(6)
                } else {
                    Button("Approve salary") {
                        onApprove()
                    }
                    .font(.caption)
                    .buttonStyle(.borderedProminent)
                    .tint(.orange)
                }
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    ContentView()
}
