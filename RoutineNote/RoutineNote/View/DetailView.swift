//
//  DetailView.swift
//  RoutineNote
//
//  Created by 문준민 on 12/7/26.
//

import SwiftUI

struct DetailView: View {
    @Environment(\.dismiss) var dismiss
    let routinesList: RoutinesList
    @Binding var routine: Routine
    @State private var editIsPresented = false
    @State private var deleteAlertIsPresented = false
    var body: some View {
        Form {
            Section {
                HStack {
                    Image(systemName: routine.symbol)
                        .font(.system(size: 50))
                    Text(routine.title)
                        .font(.largeTitle.bold())
                }
                .foregroundStyle(routine.color)
                .listRowBackground(Color.clear)
                .listRowInsets(EdgeInsets())
            }
            
            Section("Description") {
                Text(routine.description)
                    .font(.callout)
                    .lineLimit(3...5)
            }
            
            Section {
                VStack(alignment: .center) {
                    Text("\(routine.completionCount)")
                        .font(.system(size: 60, weight: .bold))
                        .foregroundStyle(.primary)
                    Text("Completions")
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity, maxHeight: 100)
                .padding(.vertical, 70)
            }
        }
        .safeAreaInset(edge: .bottom) {
            HStack(spacing: 10) {
                Button {
                    guard routine.completionCount > 0 else { return }
                    routine.completionCount -= 1
                } label: {
                    HStack {
                        Image(systemName: "minus")
                        Text("Cancel")
                    }
                    .font(.system(size: 25, weight: .semibold))
                    .foregroundStyle(routine.color)
                    .frame(maxWidth: .infinity, maxHeight: 40)
                    .padding(.vertical)
                    .background(.white)
                    .clipShape(.rect(cornerRadius: 20))
                }
                .buttonStyle(.plain)
                .padding(.vertical, 10)
                
                Button {
                    routine.completionCount += 1
                } label: {
                    HStack {
                        Image(systemName: "plus")
                        Text("Complete")
                    }
                    .font(.system(size: 25, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity, maxHeight: 40)
                    .padding(.vertical)
                    .background(routine.color)
                    .clipShape(.rect(cornerRadius: 20))
                }
                .buttonStyle(.plain)
                .padding(.vertical, 10)
            }
            .padding(.horizontal)
        }
        .navigationTitle(routine.title)
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(routine.color, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarColorScheme(.dark, for: .navigationBar)
        .toolbar {
            ToolbarItem(placement: .destructiveAction) {
                Button(role: .destructive) {
                    deleteAlertIsPresented = true
                }
            }
            ToolbarItem(placement: .topBarLeading) {
                Button {
                    editIsPresented = true
                }
                label: {
                    Image(systemName: "pencil")
                }
            }
        }
        .sheet(isPresented: $editIsPresented) {
            EditView(routine: $routine)
        }
        .alert("Delete Routine?", isPresented: $deleteAlertIsPresented) {
            Button("cancel", role: .cancel) {
                // do nothing
            }
            
            Button("Delete", role: .destructive) {
                routinesList.deleteRoutine(id: routine.id)
                dismiss()
            }
        } message: {
            Text("Are you sure you want to delete this routine? This action cannot be undone.")
        }
    }
}

#Preview {
    NavigationStack {
        DetailView(
            routinesList: RoutinesList(),
            routine: .constant(
                Routine(
                    title: "Study SwiftUI",
                    description: "Study SwiftUI every day.",
                    symbol: .book,
                    routineColor: .orange
                )
            )
        )
    }
}

