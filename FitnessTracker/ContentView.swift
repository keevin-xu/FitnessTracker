//
//  ContentView.swift
//  FitnessTracker
//
//  Created by Kevin Xu on 9/26/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var store = DataLog()
    
    var body: some View {
        NavigationStack {
            VStack {
                NavigationLink("Log Data For Today") {
                    TodayView();
                }
                NavigationLink("View History") {
                    HistoryView();
                }
                NavigationLink("View Analytics") {
                    ViewAnalyticsView();
                }
            }
        }
        .environmentObject(store)
    }
}

#Preview {
    ContentView()
}
