//
//  AddView.swift
//  RoutineNote
//
//  Created by 문준민 on 12/7/26.
//

import SwiftUI

struct AddView: View {
    @Environment(\.dismiss) var dismiss
    let routinesList: RoutinesList
    
    @State private var draft = Routine(
        title: "",
        description: "",
        symbol: .book,
        routineColor: .blue
    )
    
    var body: some View {
        NavigationStack {
            Form {
                // Routine Badge
                Section {
                    RoutineBadgeView(routine: draft)
                }
                
                // Title TextField
                Section {
                    TextField("Routine title", text:$draft.title)
                        .font(.title3.bold())
                    
                    TextField("Description", text:$draft.description, axis: .vertical)
                        .font(.callout)
                        .foregroundStyle(.secondary)
                        .lineSpacing(4)
                        .lineLimit(3...5)
                }
                
                // Color Picker
                Section {
                    ColorPickerView(selection: $draft.routineColor)
                }
                
                // Symbol Picker
                Section {
                    SymbolPickerView(selection: $draft.routineSymbol)
                }
            }
            .navigationTitle("New Routine")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(role: .cancel) {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button(role: .confirm) {
                        guard !draft.title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return }
                        
                        
                        routinesList.routines.append(draft)
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    let routinesList = RoutinesList()
    AddView(routinesList: routinesList)
}
