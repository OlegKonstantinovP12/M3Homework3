//
//  ContentView.swift
//  M3Homework3
//
//  Created by Oleg Konstantinov on 23.12.2025.
//

import SwiftUI

struct ContentView: View {
    var items = WorkList.mockData()
    var body: some View {
        ScrollView {
            VStack(alignment: .center, spacing: 24) {
                //Header
                HeaderView()
                //Recommendation
                RecommendationView()
                //Categories
                HStack {
                    ForEach(items) { item in
                        ForEach(item.categories) { category in
                            Button {
                                
                            } label: {
                                CategoriesView(image: Image(category.image), text: category.title)
                            }
                        }
                    }
                }
                
                
                //Popular recommendations
                VStack(spacing: 14) {
                    HStack {
                        ContentTextView(text: "Popular Workout Plans", typeFont: .medium, size: 18, color: .black)
                        Spacer()
                        Button {
                            //
                        } label: {
                            ContentTextView(text: "See All", color: .sensationalBlack)
                        }
                    }
                    ScrollView(.horizontal) {
                        HStack {
                            ForEach(items) { item in
                                ForEach(item.workouts) { workout in
                                    PopularView(title: workout.title, image: Image(workout.image), day: workout.date, time: workout.time)
                                    
                                }
                            }
                        }
                    }
                    .scrollIndicators(.hidden)
                }
                
            }
            .padding(.horizontal, 16)
        }
        .scrollIndicators(.hidden)
    }
}

#Preview {
    ContentView()
}
