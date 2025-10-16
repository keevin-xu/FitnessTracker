//
//  TodayView.swift
//  FitnessTracker
//
//  Created by Kevin Xu on 9/27/25.
//

import SwiftUI

struct TodayView: View {
    @EnvironmentObject var store: DataLog
    @State private var calories: String = "";
    @State private var water: String = "";
    @State private var exercise: String = "";
    @State private var weight: String = "";
    @State private var reps: String = "";
    private var todaysLog: dailyLog {
        store.retrieveLog(for: Date())
    }

    var body: some View {
        NavigationStack {
            Form {
                Section() {
                    Text(Date.now.formatted(date: .long, time: .omitted))
                        .font(.headline)
                }
                Section(header: Text("Nutrition")) {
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
                    HStack {
                        Button("Save Totals", action: {
                            saveWater()
                            saveCalories()
                        })
                        .frame(maxWidth: .infinity)
                    }
                }
                
                Section(header: Text("Add Workout Set")) {
                    TextField("Exercise Name", text: $exercise)
                    TextField("Weight", text: $weight)
                        .keyboardType(.numberPad)
                    TextField("Reps", text: $reps)
                        .keyboardType(.numberPad)
                    Button("Add Set", action: saveWorkoutSet)
                        .frame(maxWidth: .infinity)
                }
                
                Section(header: Text("Today's Sets")) {
                    if todaysLog.workoutSets.isEmpty {
                        Text("No sets logged yet...").foregroundColor(.secondary)
                    } else {
                        ForEach(todaysLog.workoutSets) { entry in
                            VStack(alignment: .leading) {
                                Text(entry.exercise).font(.headline)
                                Text("\(String(entry.weight)) lbs").font(.caption)
                                Text("\(String(entry.reps)) reps").font(.caption)
                            }
                        }
                        .onDelete(perform: deleteWorkoutSet)
                    }
                }
            }
            .navigationTitle("Today")
            .onAppear(perform: prepareInputFields)
            .toolbar { EditButton() }
        }
    }
    
    private func prepareInputFields() {
        calories = String((todaysLog.intake.calories));
        water = String((todaysLog.intake.waterOZ));
    }
    
    private func saveCalories() {
        let caloriesVal: Int = Int(calories) ?? todaysLog.intake.calories;
        store.updateCalories(for: Date(), calories: caloriesVal);
    }
    
    private func saveWater() {
        let waterVal: Int = Int(water) ?? todaysLog.intake.waterOZ;
        store.updateWater(for: Date(), water: waterVal);
    }
    
    private func saveWorkoutSet() {
        guard !exercise.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return }
        let weightVal = Int(weight) ?? 0
        let repsVal = Int(reps) ?? 0
        let newWorkoutSet = workoutSetLog(exercise: exercise, weight: weightVal, reps: repsVal)
        store.addWorkoutSet(to: Date(), workoutSet: newWorkoutSet)
        exercise = "";
        reps = "";
        weight = "";
    }
    
    private func deleteWorkoutSet(at offsets: IndexSet) {
        let entries = todaysLog.workoutSets
        for index in offsets {
            let id = entries[index].id
            store.deleteWorkoutSet(from: Date(), setId: id)
        }
    }
}

#Preview {
    TodayView().environmentObject(DataLog());
}
