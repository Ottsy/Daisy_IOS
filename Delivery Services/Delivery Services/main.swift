//
//  main.swift
//  Delivery Services
//
//  Created by Daisy on 31/10/26.
//

import Foundation

// 1. Base Class: DeliveryOrder

class DeliveryOrder {
    // Encapsulated Private Properties
    private var orderId: String
    private var customerName: String
    private var deliveryAddress: String
    private var orderValue: Double
    
    // Constructors
    init() {
        self.orderId = ""
        self.customerName = ""
        self.deliveryAddress = ""
        self.orderValue = 0.0
    }
    
    init(orderId: String, customerName: String, deliveryAddress: String, orderValue: Double) {
        self.orderId = orderId
        self.customerName = customerName
        self.deliveryAddress = deliveryAddress
        self.orderValue = orderValue
    }
    
    // Getters
    func getOrderId() -> String { return orderId }
    func getCustomerName() -> String { return customerName }
    func getDeliveryAddress() -> String { return deliveryAddress }
    func getOrderValue() -> Double { return orderValue }
    
    // Setters
    func setOrderId(_ id: String) { self.orderId = id }
    func setCustomerName(_ name: String) { self.customerName = name }
    func setDeliveryAddress(_ address: String) { self.deliveryAddress = address }
    func setOrderValue(_ value: Double) { self.orderValue = value }
    
    // Polymorphic Methods (Overridden by subclasses)
    func getDeliveryFee() -> Double {
        return 0.0
    }
    
    func getEstimatedDays() -> String {
        return "N/A"
    }
    
    // Order Summary Display
    func displaySummary() {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        let formattedValue = formatter.string(from: NSNumber(value: orderValue)) ?? "0"
        let formattedFee = formatter.string(from: NSNumber(value: getDeliveryFee())) ?? "0"
        
        print("""
        Order ID         : \(orderId)
        Customer Name   : \(customerName)
        Address         : \(deliveryAddress)
        Order Value     : \(formattedValue) VND
        Estimated Delivery: \(getEstimatedDays())
        Delivery Fee    : \(formattedFee) VND
        """)
    }
}

// 2. Derived Subclass: StandardDelivery

class StandardDelivery: DeliveryOrder {
    private let fee: Double = 20000.0 // Fixed 20,000 VND
    
    override func getDeliveryFee() -> Double {
        return fee
    }
    
    override func getEstimatedDays() -> String {
        return "3 to 5 days"
    }
    
    override func displaySummary() {
        super.displaySummary()
        print("Service Option  : Standard Delivery")
    }
}

// 3. Derived Subclass: ExpressDelivery
class ExpressDelivery: DeliveryOrder {
    private let fee: Double = 40000.0 // Fixed 40,000 VND
    
    override func getDeliveryFee() -> Double {
        return fee
    }
    
    override func getEstimatedDays() -> String {
        return "1 to 2 days"
    }
    
    override func displaySummary() {
        super.displaySummary()
        print("Service Option  : Express Delivery")
    }
}

// 4. Derived Subclass: SameDayDelivery
class SameDayDelivery: DeliveryOrder {
    private let fee: Double = 60000.0 // Fixed 60,000 VND
    
    override func getDeliveryFee() -> Double {
        return fee
    }
    
    override func getEstimatedDays() -> String {
        return "Same Day"
    }
    
    override func displaySummary() {
        super.displaySummary()
        print("Service Option  : Same-Day Delivery")
    }
}

// 5. Delivery System Manager
class DeliveryManager {
    private var orders: [DeliveryOrder] = []
    
    func addOrder(_ order: DeliveryOrder) {
        orders.append(order)
    }
    
    func printAllSummaries() {
        print("     DELIVERY SERVICE SYSTEM SUMMARY")
        for order in orders {
            order.displaySummary()
        }
    }
    
    func calculateTotalDeliveryFees() -> Double {
        return orders.reduce(0.0) { $0 + $1.getDeliveryFee() }
    }
}

// 6. Execution Test
let manager = DeliveryManager()

// Instantiate orders using specific service subclasses
let order1 = ExpressDelivery(orderId: "ORD001", customerName: "Yen Nhi", deliveryAddress: "135 District 12, HCMC", orderValue: 1200000.0)
let order2 = ExpressDelivery(orderId: "ORD002", customerName: "Yen Nhi", deliveryAddress: "456 District Go Vap, HCMC", orderValue: 1200000.0)
let order3 = SameDayDelivery(orderId: "ORD003", customerName: "Phan Hoang", deliveryAddress: "789 Tan Binh, HCMC", orderValue: 350000.0)

// Add orders to manager
manager.addOrder(order1)
manager.addOrder(order2)
manager.addOrder(order3)

// Generate reports
manager.printAllSummaries()

let formatter = NumberFormatter()
formatter.numberStyle = .decimal
let totalFeeFormatted = formatter.string(from: NSNumber(value: manager.calculateTotalDeliveryFees())) ?? "0"

print("""
TOTAL DELIVERY FEES GENERATED: \(totalFeeFormatted) VND
""")

