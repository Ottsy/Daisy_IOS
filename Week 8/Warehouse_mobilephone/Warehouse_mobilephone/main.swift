//
//  main.swift
//  Warehouse_mobilephone
//
//  Created by Daisy on 16/11/26.
//

import Foundation
import CoreImage.CIFilterBuiltins
import Combine
import SwiftUI

struct QRCodeHelper {
    static let context = CIContext()
    static let filter = CIFilter.qrCodeGenerator()
    
    static func generateQRCode(from text: String) -> Image? {
        // 1. Convert the product info string into Data
        filter.message = Data(text.utf8)
        filter.correctionLevel = "M" // medium error correction
        
        // 2. Gen QR image and scale it
        if let outputImage = filter.outputImage {
            let scaledImage = outputImage.transformed(by: CGAffineTransform(scaleX: 10, y: 10))
            if let cgImage = context.createCGImage(scaledImage, from: scaledImage.extent) {
                return Image(cgImage, scale: 1.0, label: Text("QR Code"))
            }
        }
        return nil
    }
}


// Parent Class (Superclass)
class MobilePhone: Identifiable, ObservableObject {
    let id = UUID()
    let manufacturer: String
    let series: String
    let versionColor: String
    let memorySpecs: String
    
    // ENCAPSULATION: Protected stock and status properties
    @Published private(set) var quantity: Int
    @Published private(set) var orderStatus: String
    
    init(manufacturer: String, series: String, versionColor: String, memorySpecs: String, quantity: Int) {
        self.manufacturer = manufacturer
        self.series = series
        self.versionColor = versionColor
        self.memorySpecs = memorySpecs
        self.quantity = quantity
        self.orderStatus = quantity > 0 ? "In Stock" : "Out of Stock"
    }
    
    func addStock(amount: Int) {
        guard amount > 0 else { return }
        quantity += amount
        if orderStatus != "Damaged / In Error" {
            updateStatus()
        }
    }
    
    func sellPhone(amount: Int) {
        guard orderStatus != "Damaged / In Error", amount > 0, quantity >= amount else { return }
        quantity -= amount
        updateStatus()
    }
    
    func markAsDamaged() {
        orderStatus = "Damaged / In Error"
    }
    
    func resolveError() {
        updateStatus()
    }
    
    private func updateStatus() {
        orderStatus = (quantity == 0) ? "Out of Stock" : "In Stock"
    }
    
    // POLYMORPHISM: Base method overridden by subclasses
    func getPhoneDetails() -> String {
        return """
        Manufacturer: \(manufacturer)
        Series: \(series)
        Version / Color: \(versionColor)
        Hardware: \(memorySpecs)
        Quantity: \(quantity) | Status: \(orderStatus)
        """
    }
    
    // Runtime QR Code: Re-generated dynamically whenever details/quantity change
    var qrCodeImage: Image? {
        return QRCodeHelper.generateQRCode(from: getPhoneDetails())
    }
}

// INHERITANCE + POLYMORPHISM: Brand Subclasses
class ApplePhone: MobilePhone {
    let chipModel: String
    
    init(series: String, versionColor: String, memorySpecs: String, chipModel: String, quantity: Int) {
        self.chipModel = chipModel
        super.init(manufacturer: "Apple", series: series, versionColor: versionColor, memorySpecs: memorySpecs, quantity: quantity)
    }
    
    override func getPhoneDetails() -> String {
        return super.getPhoneDetails() + "\nApple Chip: \(chipModel) (iOS)"
    }
}

class SamsungPhone: MobilePhone {
    let sPenSupport: String
    
    init(series: String, versionColor: String, memorySpecs: String, sPenSupport: String, quantity: Int) {
        self.sPenSupport = sPenSupport
        super.init(manufacturer: "Samsung", series: series, versionColor: versionColor, memorySpecs: memorySpecs, quantity: quantity)
    }
    
    override func getPhoneDetails() -> String {
        return super.getPhoneDetails() + "\nS-Pen Support: \(sPenSupport) (Android)"
    }
}

class OppoPhone: MobilePhone {
    let chargingSpeed: String
    
    init(series: String, versionColor: String, memorySpecs: String, chargingSpeed: String, quantity: Int) {
        self.chargingSpeed = chargingSpeed
        super.init(manufacturer: "Oppo", series: series, versionColor: versionColor, memorySpecs: memorySpecs, quantity: quantity)
    }
    
    override func getPhoneDetails() -> String {
        return super.getPhoneDetails() + "\nFast Charging: \(chargingSpeed)"
    }
}

class HuaweiPhone: MobilePhone {
    let osVersion: String
    
    init(series: String, versionColor: String, memorySpecs: String, osVersion: String, quantity: Int) {
        self.osVersion = osVersion
        super.init(manufacturer: "Huawei", series: series, versionColor: versionColor, memorySpecs: memorySpecs, quantity: quantity)
    }
    
    override func getPhoneDetails() -> String {
        return super.getPhoneDetails() + "\nOperating System: \(osVersion)"
    }
}

// Warehouse Manager Class
class Warehouse: ObservableObject {
    let warehouseName: String
    // ENCAPSULATION: Inventory list can only be modified through warehouse methods
    @Published private(set) var inventory: [MobilePhone] = []
    
    init(warehouseName: String) {
        self.warehouseName = warehouseName
    }
    
    func addProduct(_ phone: MobilePhone) {
        inventory.append(phone)
        // Also prints full polymorphic details to Xcode console
        print("=== NEW PRODUCT ADDED TO WAREHOUSE ===")
        print(phone.getPhoneDetails())
        print("======================================\n")
    }
    
    var totalUnits: Int {
        inventory.reduce(0) { $0 + $1.quantity }
    }
}

// ==========================================
// 3. SWIFTUI USER INTERFACE (Input + Print Info + Live QR)
// ==========================================
struct ContentView: View {
    @StateObject private var warehouse = Warehouse(warehouseName: "Main Mobile Warehouse")
    
    // User Input States
    let manufacturers = ["Apple", "Samsung", "Oppo", "Huawei"]
    @State private var selectedManufacturer = "Apple"
    @State private var seriesInput = ""
    @State private var versionColorInput = ""
    @State private var memoryInput = ""
    @State private var specialSpecInput = ""
    @State private var quantityInput = "10"
    
    // Tracks which phone is currently being printed/displayed on screen
    @State private var activePhone: MobilePhone?
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    
                    // WAREHOUSE STATUS HEADER
                    VStack(alignment: .leading, spacing: 4) {
                        Text(warehouse.warehouseName)
                            .font(.headline)
                        Text("Total Models: \(warehouse.inventory.count) | Total Units in Stock: \(warehouse.totalUnits)")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(Color.blue.opacity(0.1))
                    .cornerRadius(10)
                    
                    // STEP 1: USER INPUT SECTION
                    VStack(alignment: .leading, spacing: 12) {
                        Text("1. Input New Mobile Phone")
                            .font(.title3).bold()
                        
                        Picker("Manufacturer", selection: $selectedManufacturer) {
                            ForEach(manufacturers, id: \.self) { brand in
                                Text(brand)
                            }
                        }
                        .pickerStyle(.segmented)
                        
                        TextField("Product Series (e.g. iPhone 16 Pro, Galaxy S24)", text: $seriesInput)
                            .textFieldStyle(.roundedBorder)
                        
                        TextField("Version / Color (e.g. Pro Max - Black Titanium)", text: $versionColorInput)
                            .textFieldStyle(.roundedBorder)
                        
                        TextField("Hardware / Memory (e.g. 8GB RAM / 256GB)", text: $memoryInput)
                            .textFieldStyle(.roundedBorder)
                        
                        TextField(specialSpecPlaceholder, text: $specialSpecInput)
                            .textFieldStyle(.roundedBorder)
                        
                        TextField("Initial Quantity (e.g. 15)", text: $quantityInput)
                            .textFieldStyle(.roundedBorder)
                        
                        Button("Add Product & Print Info") {
                            createAndPrintPhone()
                        }
                        .buttonStyle(.borderedProminent)
                        .disabled(seriesInput.isEmpty)
                    }
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(12)
                    
                    // STEP 2: PRINTED PRODUCT INFO & RUNTIME QR CODE
                    if let phone = activePhone {
                        ProductDetailCard(phone: phone)
                    }
                    
                    // STEP 3: ALL WAREHOUSE PRODUCTS LIST
                    if !warehouse.inventory.isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Warehouse Inventory (Tap to inspect)")
                                .font(.headline)
                            
                            ForEach(warehouse.inventory) { item in
                                Button {
                                    activePhone = item
                                    print(item.getPhoneDetails())
                                } label: {
                                    HStack {
                                        VStack(alignment: .leading) {
                                            Text("\(item.manufacturer) \(item.series)")
                                                .bold()
                                            Text("\(item.versionColor) • Qty: \(item.quantity)")
                                                .font(.caption)
                                                .foregroundColor(.secondary)
                                        }
                                        Spacer()
                                        Text(item.orderStatus)
                                            .font(.caption)
                                            .padding(6)
                                            .background(statusColor(item.orderStatus).opacity(0.15))
                                            .foregroundColor(statusColor(item.orderStatus))
                                            .cornerRadius(6)
                                    }
                                    .padding(10)
                                    .background(Color.gray.opacity(0.08))
                                    .cornerRadius(8)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Phone Warehouse")
        }
    }
    
    // Dynamic hint text based on selected brand
    private var specialSpecPlaceholder: String {
        switch selectedManufacturer {
        case "Apple": return "Apple Chip (e.g. A18 Pro)"
        case "Samsung": return "S-Pen Support (e.g. Included / No)"
        case "Oppo": return "Charging Speed (e.g. 80W SuperVOOC)"
        default: return "OS Version (e.g. HarmonyOS 4.2)"
        }
    }
    
    // Creates the appropriate subclass based on user input (Polymorphism)
    private func createAndPrintPhone() {
        let qty = Int(quantityInput) ?? 0
        let version = versionColorInput.isEmpty ? "Standard" : versionColorInput
        let memory = memoryInput.isEmpty ? "8GB / 128GB" : memoryInput
        let spec = specialSpecInput.isEmpty ? "Standard Spec" : specialSpecInput
        
        let newPhone: MobilePhone
        
        switch selectedManufacturer {
        case "Apple":
            newPhone = ApplePhone(series: seriesInput, versionColor: version, memorySpecs: memory, chipModel: spec, quantity: qty)
        case "Samsung":
            newPhone = SamsungPhone(series: seriesInput, versionColor: version, memorySpecs: memory, sPenSupport: spec, quantity: qty)
        case "Oppo":
            newPhone = OppoPhone(series: seriesInput, versionColor: version, memorySpecs: memory, chargingSpeed: spec, quantity: qty)
        default:
            newPhone = HuaweiPhone(series: seriesInput, versionColor: version, memorySpecs: memory, osVersion: spec, quantity: qty)
        }
        
        warehouse.addProduct(newPhone)
        activePhone = newPhone
        
        // Clear text fields for next entry
        seriesInput = ""
        versionColorInput = ""
        memoryInput = ""
        specialSpecInput = ""
        quantityInput = "10"
    }
    
    private func statusColor(_ status: String) -> Color {
        if status == "Damaged / In Error" { return .orange }
        if status == "Out of Stock" { return .red }
        return .green
    }
}

// 4. REUSABLE CARD TO PRINT DETAILS & LIVE QR
struct ProductDetailCard: View {
    @ObservedObject var phone: MobilePhone
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("2. Printed Product Information")
                .font(.title3).bold()
            
            HStack(alignment: .top, spacing: 16) {
                // Prints all polymorphic details on screen
                Text(phone.getPhoneDetails())
                    .font(.system(.subheadline, design: .monospaced))
                    .frame(maxWidth: .infinity, alignment: .leading)
                
                // Live Runtime QR Code
                if let qr = phone.qrCodeImage {
                    qr
                        .interpolation(.none)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 120, height: 120)
                }
            }
            
            // Live Warehouse Actions (Updates Quantity, Status, and QR Code immediately)
            HStack {
                Button("Sell 1") { phone.sellPhone(amount: 1) }
                    .buttonStyle(.borderedProminent)
                
                Button("Restock +5") { phone.addStock(amount: 5) }
                    .buttonStyle(.bordered)
                
                Button("Damaged") { phone.markAsDamaged() }
                    .buttonStyle(.bordered)
                    .tint(.orange)
                
                if phone.orderStatus == "Damaged / In Error" {
                    Button("Fix Error") { phone.resolveError() }
                        .buttonStyle(.bordered)
                        .tint(.green)
                }
            }
        }
        .padding()
        .background(Color.green.opacity(0.08))
        .cornerRadius(12)
    }
}
