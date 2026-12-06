//
//  ContentView.swift
//  Navigation
//
//  Created by 문준민 on 12/2/26.
//

import SwiftUI

struct DetailView: View {
    var number: Int
    @State var title: String = "Navigation"
    @Binding var path: NavigationPath

    var body: some View {
        NavigationLink("Go to Random Number", value: Int.random(in: 1...1000))
        .navigationTitle($title)
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(.blue, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarColorScheme(.dark, for: .navigationBar)
        .toolbar {
            ToolbarItem(placement: .navigation) {
                Button("Home") {
                    path = NavigationPath()
                }
            }
//            ToolbarItem(placement: .confirmationAction) {
//                Button("저장") {
//                    print("Saved")
//                }
//            }
//            ToolbarItem(placement: .destructiveAction) {
//                Button("삭제") {
//                    print("Deleted")
//                }
//            }
//            ToolbarItem(placement: .cancellationAction) {
//                Button("취소") {
//                    print("Cancelled")
//                }
//            }
        }
    }
}

struct ContentView: View {
    @State private var pathStore = PathStore()

    var body: some View {
        NavigationStack(path: $pathStore.path) {
            DetailView(number: 0, path: $pathStore.path)
            .navigationDestination(for: Int.self) { i in
                DetailView(number: i, path: $pathStore.path)
            }
        }
    }
}

#Preview {
    ContentView()
}
