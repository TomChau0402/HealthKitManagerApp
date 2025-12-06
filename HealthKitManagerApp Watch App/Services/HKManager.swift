//
//  HKManager.swift
//  HealthKitManagerApp
//

import Foundation
import HealthKit
import Combine

class HKManager: ObservableObject {
    private let healthStore = HKHealthStore()
    
    init() {
        
    }
    
    private func requestAuthorization() {
        let typesToShare: Set = [
            HKObjectType.quantityType(forIdentifier: .heartRate)!,
            HKObjectType.quantityType(forIdentifier: .activeEnergyBurned)!
        ]
        
        let typesToRead: Set = [
            HKObjectType.quantityType(forIdentifier: .heartRate)!,
            HKObjectType.quantityType(forIdentifier: .activeEnergyBurned)!
          ]
        healthStore.requestAuthorization(toShare: typesToShare, read: typesToRead) { success, error in
            if success {
                self.startTrackingHKData()
            }
            
        }
    }
    func startTrackingHKData() {
        guard let heartRateType = HKObjectType.quantityType(forIdentifier: .heartRate) else { return }
        
        let startDate = Calendar.current.startOfDay(for: Date())
        
        let timePredicate = HKQuery.predicateForSamples(withStart: startDate, end: Date())

        HKSampleQuery(
            sampleType: heartRateType,
            predicate: timePredicate,
            limit: 100,
            sortDescriptors: [
                NSSortDescriptor(key: "StartDate", ascending: true)
            ]
            ) { (query, results, error) in
            
        }
            
            

    }
    
}
