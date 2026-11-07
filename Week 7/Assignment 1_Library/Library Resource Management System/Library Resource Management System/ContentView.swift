//
//  ContentView.swift
//  Library Resource Management System
//
//  Created by Daisy on 6/11/26.


//
//  ContentView.swift
//  Library Management System
//

import SwiftUI

struct ContentView: View {
    // Initializing Sample Data using @State
    @State private var book1 = PrintedBook(
        id: "BK001", title: "SwiftUI Essentials", creator: "Apple Education",
        year: 2026, isbn: "978-0-123456-78-9", borrowPeriodDays: 14, depositFee: 50000.0
    )
    
    @State private var journalRestricted = AcademicJournal(
        id: "JR001", title: "Nature Quantum Physics", creator: "Nature Publishing",
        year: 2025, volume: 42, issue: 3, isLibraryOnly: true
    )
    
    @State private var digitalFull = DigitalMaterial(
        id: "DG001", title: "Satellite Remote Sensing Data", creator: "Space Research Lab",
        year: 2026, accessUrl: "https://library.space.edu/rs", maxUsers: 2, activeUsers: 2
    )

    // State for rejected operation alerts
    @State private var alertErrorMessage: String = ""
    @State private var showAlert: Bool = false

    var body: some View {
        NavigationStack {
            List {
                Section(header: Text("Library Resources")) {
                    ResourceRowView(resource: book1, onBorrow: { borrow(book1) }, onReturn: { returnItem(book1) })
                    ResourceRowView(resource: journalRestricted, onBorrow: { borrow(journalRestricted) }, onReturn: { returnItem(journalRestricted) })
                    ResourceRowView(resource: digitalFull, onBorrow: { borrow(digitalFull) }, onReturn: { returnItem(digitalFull) })
                }
            }
            .navigationTitle("Library System")
            .alert("Operation Rejected", isPresented: $showAlert) {
                Button("OK", role: .cancel) { }
            } message: {
                Text(alertErrorMessage)
            }
        }
    }

    private func borrow(_ resource: LibraryResource) {
        do {
            try resource.borrowResource()
        } catch {
            alertErrorMessage = error.localizedDescription
            showAlert = true
        }
    }
    
    private func returnItem(_ resource: LibraryResource) {
        do {
            try resource.returnResource()
        } catch {
            alertErrorMessage = error.localizedDescription
            showAlert = true
        }
    }
}

// Subview for rendering resource rows
struct ResourceRowView: View {
    let resource: LibraryResource
    var onBorrow: () -> Void
    var onReturn: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(resource.title)
                    .font(.headline)
                Spacer()
                Text(resource.getResourceType())
                    .font(.caption2)
                    .padding(4)
                    .background(Color.blue.opacity(0.1))
                    .cornerRadius(4)
            }
            
            Text("Author/Creator: \(resource.creator) (\(resource.year))")
                .font(.subheadline)
                .foregroundColor(.secondary)
            
            // Specialized details display
            if let book = resource as? PrintedBook {
                Text("ISBN: \(book.isbn) | Period: \(book.borrowPeriodDays) days | Deposit: \(Int(book.depositFee)) VND")
                    .font(.caption)
            } else if let journal = resource as? AcademicJournal {
                Text("Vol: \(journal.volume), Issue: \(journal.issue) | \(journal.isLibraryOnly ? "In-Library Only" : "Borrowable")")
                    .font(.caption)
                    .foregroundColor(journal.isLibraryOnly ? .red : .green)
            } else if let digital = resource as? DigitalMaterial {
                Text("Active Users: \(digital.activeUsers)/\(digital.maxUsers)")
                    .font(.caption)
                    .foregroundColor(digital.activeUsers >= digital.maxUsers ? .red : .blue)
            }
            
            HStack {
                Text("Fee: \(Int(resource.calculateBorrowingFee())) VND")
                    .font(.caption).bold()
                
                Spacer()
                
                if resource.checkIsBorrowed() {
                    Button("Return") { onReturn() }
                        .buttonStyle(.bordered)
                        .tint(.orange)
                } else {
                    Button("Borrow / Access") { onBorrow() }
                        .buttonStyle(.borderedProminent)
                }
            }
        }
        .padding(.vertical, 6)
    }
}

#Preview {
    ContentView()
}
