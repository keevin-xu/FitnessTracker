//
//  ViewAnalytics.swift
//  FitnessTracker
//
//  Created by Kevin Xu on 10/6/25.
//

import SwiftUI
import Charts

struct ViewAnalyticsView: View {
    @EnvironmentObject var store: DataLog;
    private var sortedDates: [Date] {
        store.allData.keys.sorted(by: { $0 > $1 })
    }
    
    var body: some View {
        ScrollView {
            VStack {
                VStack {
                    Text("Water Intake Over Time")
                    Chart {
                        ForEach(store.allData.sorted(by: { $0.key < $1.key }), id: \.key) { date, log in
                            if log.intake.waterOZ > 0 { // only logged days
                                LineMark(
                                    x: .value("Date", date),
                                    y: .value("Water (oz)", log.intake.waterOZ)
                                )
                                PointMark(
                                    x: .value("Date", date),
                                    y: .value("Water (oz)", log.intake.waterOZ)
                                )
                            }
                        }
                    }
                    .chartYAxisLabel("Water (oz)")
                    .chartXAxis {
                        AxisMarks(values: .automatic(desiredCount: 5)) { value in
                            if let dateValue = value.as(Date.self) {
                                AxisValueLabel {
                                    Text(dateValue.formatted(.dateTime.month().day()))
                                }
                            }
                        }
                    }
                    .padding()
                }
                
                VStack {
                    Text("Calories Over Time")
                    Chart {
                        ForEach(store.allData.sorted(by: { $0.key < $1.key }), id: \.key) { date, log in
                            if log.intake.calories > 0 { // only logged days
                                LineMark(
                                    x: .value("Date", date),
                                    y: .value("Calories", log.intake.calories)
                                )
                                PointMark(
                                    x: .value("Date", date),
                                    y: .value("Calories", log.intake.calories)
                                )
                            }
                        }
                    }
                    .chartYAxisLabel("Calories")
                    .chartXAxis {
                        AxisMarks(values: .automatic(desiredCount: 5)) { value in
                            if let dateValue = value.as(Date.self) {
                                AxisValueLabel {
                                    Text(dateValue.formatted(.dateTime.month().day()))
                                }
                            }
                        }
                    }
                    .padding()
                }
                
                VStack {
                    Text("Workout Sets Over Time")
                    Chart {
                        ForEach(store.allData.sorted(by: { $0.key < $1.key }), id: \.key) { date, log in
                            if log.workoutSets.count > 0 { // only logged days
                                LineMark(
                                    x: .value("Date", date),
                                    y: .value("Sets", log.workoutSets.count)
                                )
                                PointMark(
                                    x: .value("Date", date),
                                    y: .value("Sets", log.workoutSets.count)
                                )
                            }
                        }
                    }
                    .chartYAxisLabel("Sets")
                    .chartXAxis {
                        AxisMarks(values: .automatic(desiredCount: 5)) { value in
                            if let dateValue = value.as(Date.self) {
                                AxisValueLabel {
                                    Text(dateValue.formatted(.dateTime.month().day()))
                                }
                            }
                        }
                    }
                    .padding()
                }
            }
            .padding(.top, 50)

        }
        
    }
}
#Preview {
    ViewAnalyticsView().environmentObject(DataLog())
}
