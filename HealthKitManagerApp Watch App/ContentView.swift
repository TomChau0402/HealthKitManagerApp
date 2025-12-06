
import SwiftUI
import Charts
import Combine

struct ContentView: View {
    @StateObject private var hkManager = HKManager()
    
    var body: some View {
        VStack (spacing: 12) {
            if !hkManager.heartRate.isEmpty {
                Text("Heart Rate")
                    .font(.headline)
                Chart(hkManager.heartRate, id: \.startDate) {
                    LineMark(
                        x: .value("Time", $0.startDate),
                        y: .value("Rate", $0.quantity.doubleValue(
                            for: HKUnit.count().unitDivided(by: .HKUnit.minute()))
                        
                        )
                        .foregroundStyle(.red)
                
            }
        }
            
    }
}

#Preview {
    ContentView()
}
