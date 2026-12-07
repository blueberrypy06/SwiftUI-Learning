//
//  ContentView.swift
//  RoutineNote
//
//  Created by 문준민 on 12/7/26.
//

import SwiftUI

struct ContentView: View {
    @State private var routinesList = RoutinesList()
    @State private var isPresented = false
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack {
                    ForEach(routinesList.routines) { routine in
                        NavigationLink(value: routine.id) {
                            RoutineCard(routine: routine)
                        }
                    }
                }
            }
            .navigationTitle("RoutineNote")
            .navigationDestination(for: UUID.self) { id in
                if let index = routinesList.routines.firstIndex(
                    where: { $0.id == id }
                ) {
                    DetailView(routinesList: routinesList,routine: $routinesList.routines[index])
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        isPresented = true
                    }
                    label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $isPresented) {
                AddView(routinesList: routinesList)
            }
        }
    }
}

#Preview {
    ContentView()
}
