//
//  ContentView.swift
//  Fitness Center Membership Management System
//
//  Created by Daisy on 6/11/26.
//

import SwiftUI

struct ContentView: View {
    // Sample Data
    @State private var member1 = BasicMembership(id: "MB001", memberName: "Van Ly", monthlyFee: 500000)
    
    @State private var member2 = PremiumMembership(id: "MB002", memberName: "Stella", monthlyFee: 900000, maxGroupClasses: 3)
    
    @State private var member3 = PTMembership(id: "MB003", memberName: "Yen Nhi", baseFee: 1500000, sessionsRemaining: 1, sessionRate: 500000)
    
    // UI and Error State
    @State private var alertErrorMessage: String = ""
    @State private var showAlert: Bool = false
    @State private var uiRefreshTrigger: Bool = false

    var body: some View {
        NavigationStack {
            List {
                Section(header: Text("Membership List")) {
                    
                    // ROW 1: Basic Member
                    MembershipRow(member: member1) {
                        Button("Basic Check-in") {
                            do {
                                try member1.checkIn()
                                uiRefreshTrigger.toggle()
                            } catch { showError(error) }
                        }
                        .buttonStyle(.bordered)
                    }
                    
                    // ROW 2: Premium Member
                    MembershipRow(member: member2) {
                        VStack(alignment: .trailing, spacing: 6) {
                            Text("Classes used: \(member2.usedGroupClasses)/\(member2.maxGroupClasses)")
                                .font(.caption).foregroundColor(.blue)
                            Button("Attend Group Class") {
                                do {
                                    try member2.attendGroupClass()
                                    uiRefreshTrigger.toggle()
                                } catch { showError(error) }
                            }
                            .buttonStyle(.bordered)
                        }
                    }
                    
                    // ROW 3: PT Member
                    MembershipRow(member: member3) {
                        VStack(alignment: .trailing, spacing: 6) {
                            Text("Sessions Remaining: \(member3.sessionsRemaining)")
                                .font(.caption).foregroundColor(.purple)
                                .bold()
                            
                            Button("Use PT Session") {
                                do {
                                    try member3.usePTSession()
                                    uiRefreshTrigger.toggle()
                                } catch { showError(error) }
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(.purple)
                        }
                    }
                }
                
                // VALIDATION TESTING SECTION
                Section(header: Text("Validation Testing")) {
                    Button(member1.isSuspended ? "Reactivate MB001" : "Suspend MB001") {
                        member1.toggleSuspension()
                        uiRefreshTrigger.toggle()
                    }
                    .foregroundColor(member1.isSuspended ? .green : .red)
                    
                    Text("Instruction: Suspend MB001, then click 'Basic Check-in' above to trigger the rejection alert.")
                        .font(.caption2)
                        .foregroundColor(.gray)
                }
            }
            .id(uiRefreshTrigger)
            .navigationTitle("Fitness Center")
            .alert("Operation Rejected", isPresented: $showAlert) {
                Button("Understood", role: .cancel) { }
            } message: {
                Text(alertErrorMessage)
            }
        }
    }
    
    private func showError(_ error: Error) {
        alertErrorMessage = error.localizedDescription
        showAlert = true
    }
}

// Reusable view for membership rows
struct MembershipRow<ActionView: View>: View {
    let member: FitnessMembership
    let actionView: ActionView
    
    init(member: FitnessMembership, @ViewBuilder actionView: () -> ActionView) {
        self.member = member
        self.actionView = actionView()
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(member.memberName).font(.headline)
                Spacer()
                Text(member.getPlanName())
                    .font(.caption2)
                    .padding(4)
                    .background(Color.orange.opacity(0.2))
                    .cornerRadius(4)
            }
            
            Text("ID: \(member.id) | Status: \(member.isSuspended ? "Suspended" : "Active")")
                .font(.caption)
                .foregroundColor(member.isSuspended ? .red : .green)
            
            Text("Benefits: \(member.getBenefits())")
                .font(.caption)
                .foregroundColor(.secondary)
            
            HStack(alignment: .bottom) {
                Text("Charges: \(Int(member.calculateCharges())) VND")
                    .font(.subheadline).bold()
                Spacer()
                actionView
            }
            .padding(.top, 4)
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    ContentView()
}
