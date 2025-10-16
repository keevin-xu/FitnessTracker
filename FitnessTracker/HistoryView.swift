//
//  HistoryView.swift
//  FitnessTracker
//
//  Created by Kevin Xu on 9/27/25.
//

import SwiftUI

struct HistoryView: View {
    @EnvironmentObject var store: DataLog
    private var sortedDates: [Date] {
        store.allData.keys.sorted(by: { $0 > $1 })
    }
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(sortedDates, id: \.self) { date in
                    NavigationLink(destination: DayView(date: date)) {
                        VStack(alignment: .leading) {
                            Text(dateFormatted(date))
                                .font(.headline)
                            if let log = store.allData[date] {
                                Text("\(log.workoutSets.count) workout sets")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                                Text("\(log.intake.calories) calories, \(log.intake.waterOZ) oz water")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                        }
                    }
                }
            }
            .navigationTitle("History")
        }
    }
    
    private func dateFormatted(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: date)
    }
}

struct DayView: View {
    @EnvironmentObject var store: DataLog
    @State private var calories: String = "";
    @State private var water: String = "";
    @State private var exercise: String = "";
    @State private var weight: String = "";
    @State private var reps: String = "";
    private var todaysLog: dailyLog {
        store.retrieveLog(for: date)
    }
    let date: Date;
    
    var body: some View {
        Form {
            Section(header: Text("Daily Totals")) {
                HStack {
                    Text("Calories")
                    Spacer()
                    TextField("0", text: $calories)
                        .keyboardType(.numberPad)
                        .multilineTextAlignment(.trailing)
                        .onSubmit(saveCalories)
                }
                HStack {
                    Text("Water (oz)")
                    Spacer()
                    TextField("0", text: $water)
                        .keyboardType(.numberPad)
                        .multilineTextAlignment(.trailing)
                        .onSubmit(saveWater)
                }
                Button("Save Totals", action: {
                    saveCalories()
                    saveWater()
                })
            }
            
            Section(header: Text("Workouts")) {
                if todaysLog.workoutSets.isEmpty {
                    Text("No workouts").foregroundColor(.secondary)
                } else {
                    ForEach(todaysLog.workoutSets) { entry in
                        VStack(alignment: .leading) {
                            Text(entry.exercise).font(.headline)
                            Text(String(entry.weight)).font(.caption)
                            Text(String(entry.reps)).font(.caption)
                        }
                    }
                    .onDelete(perform: deleteWorkoutSet)
                }
            }
        }
        .navigationTitle(dateTitle())
        .onAppear(perform: prepareInputFields)
        .toolbar { EditButton() }
    }
    
    private func dateTitle() -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: date)
    }
    
    private func prepareInputFields() {
        calories = String((todaysLog.intake.calories));
        water = String((todaysLog.intake.waterOZ));
    }
    
    private func saveCalories() {
        let caloriesVal: Int = Int(calories) ?? todaysLog.intake.calories;
        store.updateCalories(for: date, calories: caloriesVal);
    }
    
    private func saveWater() {
        let waterVal: Int = Int(water) ?? todaysLog.intake.waterOZ;
        store.updateWater(for: date, water: waterVal);
    }
    
    private func deleteWorkoutSet(at offsets: IndexSet) {
        let entries = todaysLog.workoutSets
        for index in offsets {
            let id = entries[index].id
            store.deleteWorkoutSet(from: date, setId: id)
        }
    }
    
}

#Preview {
    HistoryView().environmentObject(DataLog())
}
