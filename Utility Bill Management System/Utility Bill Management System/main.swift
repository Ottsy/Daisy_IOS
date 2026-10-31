//
//  main.swift
//  Utility Bill Management System
//
//  Created by Daisy on 31/10/26.
//


//Exercise 1
import Foundation

class UtilityBill {
    private var billId: String
    private var customerName: String
    private var customerAddress: String
    private var billingMonth: Int
    private var billingYear: Int
    
    init() {
        self.billId = ""
        self.customerName = ""
        self.customerAddress = ""
        self.billingMonth = 1
        self.billingYear = 2026
    }
    
    // Parameterized Constructor
    init(billId: String, customerName: String, customerAddress: String, billingMonth: Int, billingYear: Int) {
        self.billId = billId
        self.customerName = customerName
        self.customerAddress = customerAddress
        self.billingMonth = billingMonth
        self.billingYear = billingYear
    }
    //getters
    func getBillId() -> String { return billId }
    func getCustomerName() -> String { return customerName }
    func getCustomerAddress() -> String { return customerAddress }
    func getBillingMonth() -> Int { return billingMonth }
    func getBillingYear() -> Int { return billingYear }
    
    // Setters
    func setBillId(_ id: String) { self.billId = id }
    func setCustomerName(_ name: String) { self.customerName = name }
    func setCustomerAddress(_ address: String) { self.customerAddress = address }
    func setBillingMonth(_ month: Int) { self.billingMonth = month }
    func setBillingYear(_ year: Int) { self.billingYear = year }
    
    // Polymorphic Method (Overridden by subclasses)
    func calculateTotalCharge() -> Double {
        return 0.0
    }
    //display
    func displayBillSummary() {
            let formatter = NumberFormatter()
            formatter.numberStyle = .decimal
            let formattedCharge = formatter.string(from: NSNumber(value: calculateTotalCharge())) ?? "0"
            
            print("""
            Bill ID         : \(billId)
            Customer Name   : \(customerName)
            Address         : \(customerAddress)
            Billing Period  : \(billingMonth)/\(billingYear)
            Total Charge    : \(formattedCharge) VND
            """)
        }
    }
//Derived Subclass: ElectricityBill
class ElectricityBill: UtilityBill {
    private var consumptionKWh: Double
    private let ratePerKWh: Double = 2500.0
    
    init(billId: String, customerName: String, customerAddress: String, billingMonth: Int, billingYear: Int, consumptionKWh: Double) {
        self.consumptionKWh = consumptionKWh
        super.init(billId: billId, customerName: customerName, customerAddress: customerAddress, billingMonth: billingMonth, billingYear: billingYear)
    }
    
    // Getter & Setter
    func getConsumptionKWh() -> Double { return consumptionKWh }
    func setConsumptionKWh(_ consumption: Double) { self.consumptionKWh = consumption }
    
    // Overridden Charge Calculation
    override func calculateTotalCharge() -> Double {
        return consumptionKWh * ratePerKWh
    }
    
    override func displayBillSummary() {
        super.displayBillSummary()
        print("Service Type     : Electricity (\(consumptionKWh) kWh @ 2,500 VND/kWh)")
    }
}


// 3. Derived Subclass: WaterBill

class WaterBill: UtilityBill {
    private var consumptionM3: Double
    private let ratePerM3: Double = 10000.0 // 10,000 VND/m³
    
    init(billId: String, customerName: String, customerAddress: String, billingMonth: Int, billingYear: Int, consumptionM3: Double) {
        self.consumptionM3 = consumptionM3
        super.init(billId: billId, customerName: customerName, customerAddress: customerAddress, billingMonth: billingMonth, billingYear: billingYear)
    }
    
    // Getter & Setter
    func getConsumptionM3() -> Double { return consumptionM3 }
    func setConsumptionM3(_ consumption: Double) { self.consumptionM3 = consumption }
    
    // Overridden Charge Calculation
    override func calculateTotalCharge() -> Double {
        return consumptionM3 * ratePerM3
    }
    
    override func displayBillSummary() {
        super.displayBillSummary()
        print("Service Type     : Water (\(consumptionM3) m³ @ 10,000 VND/m³)")
    }
}


// 4. Derived Subclass: InternetBill

class InternetBill: UtilityBill {
    private let monthlyFee: Double = 200000.0 // 200,000 VND fixed
    
    override init(billId: String, customerName: String, customerAddress: String, billingMonth: Int, billingYear: Int) {
        super.init(billId: billId, customerName: customerName, customerAddress: customerAddress, billingMonth: billingMonth, billingYear: billingYear)
    }
    
    // Overridden Charge Calculation
    override func calculateTotalCharge() -> Double {
        return monthlyFee
    }
    
    override func displayBillSummary() {
        super.displayBillSummary()
        print("Service Type     : Internet (Fixed Subscription Fee)")
    }
}


// 5. Utility Bill System Manager (Demonstrating Extensibility & Processing)

class UtilityBillSystem {
    private var bills: [UtilityBill] = []
    
    func addBill(_ bill: UtilityBill) {
        bills.append(bill)
    }
    
    func generateAllSummaries() {
        print("   MONTHLY UTILITY BILLING SYSTEM SUMMARY\n")
        for bill in bills {
            bill.displayBillSummary()
        }
    }
    
    func calculateTotalCompanyRevenue() -> Double {
        return bills.reduce(0.0) { $0 + $1.calculateTotalCharge() }
    }
}

// 6. Main Execution (Command-line testing)
let manager = UtilityBillSystem()

// Create bills using specific subclasses
let eBill = ElectricityBill(billId: "ELE001", customerName: "Van Ly", customerAddress: "135 District 12, HCMC", billingMonth: 10, billingYear: 2026, consumptionKWh: 150.0)
let wBill = WaterBill(billId: "WAT001", customerName: "Yen Nhi", customerAddress: "456 District Go Vap, HCMC", billingMonth: 10, billingYear: 2026, consumptionM3: 25.0)
let iBill = InternetBill(billId: "INT001", customerName: "An Tran", customerAddress: "100 District 1, HCMC", billingMonth: 10, billingYear: 2026)

// Add bills to the manager
manager.addBill(eBill)
manager.addBill(wBill)
manager.addBill(iBill)

// Display summaries & total revenue
manager.generateAllSummaries()

let formatter = NumberFormatter()
formatter.numberStyle = .decimal
let formattedRevenue = formatter.string(from: NSNumber(value: manager.calculateTotalCompanyRevenue())) ?? "0"

print("""
TOTAL REVENUE FOR ALL SERVICES: \(formattedRevenue) VND
""")

