//
//  WorkList.swift
//  M3Homework3
//
//  Created by Oleg Konstantinov on 25.12.2025.
//

import Foundation

struct WorkList: Identifiable {
    var id: String = UUID().uuidString
    
    var workouts: [Workout]
    var categories: [Category]
    
    static func mockData() -> [WorkList] {
        [
            WorkList(workouts: [
                Workout(title: "Simple Home Workout", image: "homeWorkout", date: "30 days", time: "15 min/day"),
                Workout(title: "Upper Body Builder", image: "bodyBuilder", date: "15 days", time: "20 min/day"),
                Workout(title: "Healing Yoga Session", image: "yogaSession", date: "15 days", time: "1 hour/day"),
            ], categories: [
                Category(title: "Strength", image: "strength"),
                Category(title: "Flexible", image: "flexible"),
                Category(title: "Cardio", image: "cardio"),
                Category(title: "Balance", image: "balance"),
            ])
        ]
    }
}

struct Category: Identifiable {
    var id: String = UUID().uuidString
    var title: String
    var image: String
    
}
struct Workout: Identifiable {
    var id: String = UUID().uuidString
    var title: String
    var image: String
    var date: String
    var time: String
}
