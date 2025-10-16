//
//  DataTypes.swift
//  FitnessTracker
//
//  Created by Kevin Xu on 9/27/25.
//

import Foundation

struct dailyLog: Identifiable, Codable, Equatable {
    let id: UUID;
    var date: Date;
    var intake: intakeLog;
    var workoutSets: [workoutSetLog];
    
    init(id: UUID = UUID(), date: Date, intake: intakeLog = intakeLog(), workoutSets: [workoutSetLog] = []) {
        self.id = id;
        self.date = date;
        self.intake = intake;
        self.workoutSets = workoutSets;
    }
}

struct intakeLog: Identifiable, Codable, Equatable {
    let id: UUID;
    var waterOZ: Int;
    var calories: Int;
    var steps: Int;
    
    init(id: UUID = UUID(), waterOZ: Int = 0, calories: Int = 0, steps: Int = 0) {
        self.id = id;
        self.waterOZ = waterOZ;
        self.calories = calories;
        self.steps = steps;
    }
}

struct workoutSetLog: Identifiable, Codable, Equatable {
    let id: UUID;
    var exercise: String;
    var weight: Int;
    var reps: Int;
    
    init(id: UUID = UUID(), exercise: String = "", weight: Int = 0, reps: Int = 0) {
        self.id = id;
        self.exercise = exercise;
        self.weight = weight;
        self.reps = reps;
    }
}
