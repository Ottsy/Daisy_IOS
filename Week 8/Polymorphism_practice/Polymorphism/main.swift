//
//  main.swift
//  Polymorphism
//
//  Created by Daisy on 16/11/26.
//

class CampusPlace {
    let name: String
    init(name: String) {self.name = name}
    func visitMessage() -> String {"Visiting \(name)"}
}

/*property and method
 - (let name: String) and init(name: ): is the property shared
 - The method can subclasses customize: "visitMessage()"
 */

//override behavior in Subclasses
class Classroom: CampusPlace {
    override func visitMessage() -> String {
        "Attend a lesson at \(name)"
    }
}
class Library: CampusPlace {
    override func visitMessage() -> String {
        "Read books at \(name)"
    }
}
class Laboratory: CampusPlace {
    override func visitMessage() -> String {
        "conduct an experiment at \(name)"
    }
}

//task3: Add 2 more campus place types with meaningful, distinct visitMessage() behavior
class Cafeteria: CampusPlace {
    override func visitMessage() -> String {
        "Grab a snack at \(name)"
    }
}

class Gym: CampusPlace {
    override func visitMessage() -> String {
        "Work out at \(name)"
    }
}

//task4: store different subclass instances in 1 array typed as [CampusPlace]
let places: [CampusPlace] = [
    Classroom(name: "Room A101"),
    Library(name: "Central Library"),
    Laboratory(name: "Physics Lab"),
    Cafeteria(name: "3rd Cafeteria"),
    Gym(name: "Gym Hall")
]
for place in places {
    print(place.visitMessage())  //runtime polymorphism
}

/* Why does each element call a different implementation
 - Due to runtime polymorphism: the actual runtime type of the object when visitMessage() is called and automatically executes the correct overriden version
 What happens if override is removed from Library?
 - Will be error since a subclass cannot override a superclass method without explicitly marking it with o"override"*/

//Task5: protocal-based polymorphism
//define a common contract for obtaining a coordinate
struct Coordinate {
    let latitude: Double
    let longtitude: Double
}
protocol LocationProvider {
    func currentLocation() -> Coordinate?
}

// implement 2 providers. They share the same interface but obtain values differently
//1. mock provider
class MockLocationProvider: LocationProvider {
    func currentLocation() -> Coordinate? {
        Coordinate(latitude: 10.8705, longtitude: 106.8039)
    }
}
//2. Unavailable provider
class UnavailableLocationProvider: LocationProvider {
    func currentLocation() -> Coordinate? { nil }
}
//3. a third provider
class StaticLocationProvider: LocationProvider {
    func currentLocation() -> Coordinate? {
        return Coordinate(latitude: 10.8790, longtitude: 106.8012)
    }
}

// Controller depends on the protocol, not a specific implementation
class LocationController {
    private let provider: any LocationProvider
    init(provider: any LocationProvider) {
        self.provider = provider
    }
    func showLocation() {
        guard let location = provider.currentLocation() else {
            print("Location unavailable")
            return
        }
        print("\n-------------\n")
        print("Lat: \(location.latitude), Long: \(location.longtitude)")
    }
}

let demo = LocationController(provider: MockLocationProvider())
demo.showLocation()
let offline = LocationController(provider: UnavailableLocationProvider())
offline.showLocation()
let customDemo = LocationController(provider: StaticLocationProvider())
print("\nStatic/ Custom Provider: ")
customDemo.showLocation()
