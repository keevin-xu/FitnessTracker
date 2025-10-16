//
//  DataLog.swift
//  FitnessTracker
//
//  Created by Kevin Xu on 9/27/25.
//

import Foundation

final class DataLog: ObservableObject {
    @Published private(set) var allData: [Date: dailyLog] = [:];
    
    private let storageKey = "fitness_tracker_data"

    init () {
        loadData()
        checkTodayExists()
    }
    
    func checkTodayExists() {
        let today = Date().startOfDay
        if (allData[today] == nil) {
            allData[today] = dailyLog(date: today);
        }
    }
    
    func retrieveLog(for date: Date) -> dailyLog {
        let today = date.startOfDay
        if let exists = allData[today] {
            return exists;
        }
        let newDailyLog = dailyLog(date: today);
        allData[today] = newDailyLog;
        saveData();
        return newDailyLog;
    }
    
    func update(data: dailyLog) {
        allData[data.date.startOfDay] = data;
        saveData();
    }
    
    private func saveData() {
        do {
            let encoder = JSONEncoder()
            encoder.dateEncodingStrategy = .iso8601
            let encoded = try encoder.encode(serializableContainer())
            UserDefaults.standard.set(encoded, forKey: storageKey)
        } catch {
            print("Failed to save logs: \(error)")
        }
    }
    
    private func loadData() {
        guard let data = UserDefaults.standard.data(forKey: storageKey) else { return }
        do {
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .iso8601
            let container = try decoder.decode(SerializableLogsContainer.self, from: data)
            allData = container.toDictionary()
        } catch {
            print("Failed to load logs: \(error)")
        }
    }
    
    func updateCalories(for date: Date, calories: Int) {
        var log = retrieveLog(for: date)
        log.intake.calories = calories;
        update(data: log);
    }
    
    func updateWater(for date: Date, water: Int) {
        var log = retrieveLog(for: date)
        log.intake.waterOZ = water;
        update(data: log);
    }
    
    func addWorkoutSet(to date: Date, workoutSet: workoutSetLog) {
        var log = retrieveLog(for: date)
        log.workoutSets.append(workoutSet);
        update(data: log);
    }
    
    func deleteWorkoutSet(from date: Date, setId: UUID) {
        var log = retrieveLog(for: date)
        log.workoutSets.removeAll { workout in workout.id == setId}
        update(data: log);
    }
    
    private func serializableContainer() -> SerializableLogsContainer {
        let formatter = ISO8601DateFormatter()
        let keyed = allData.reduce(into: [String: dailyLog]()) { partialResult, pair in
            partialResult[formatter.string(from: pair.key)] = pair.value
        }
        return SerializableLogsContainer(storage: keyed)
    }
}


private struct SerializableLogsContainer: Codable {
    let storage: [String: dailyLog]

    func toDictionary() -> [Date: dailyLog] {
        let formatter = ISO8601DateFormatter()
        var result: [Date: dailyLog] = [:]
        for (key, value) in storage {
            if let date = formatter.date(from: key)?.startOfDay {
                result[date] = value
            }
        }
        return result
    }
}

extension Date {
    var startOfDay: Date {
        Calendar.current.startOfDay(for: self);
    }
}
