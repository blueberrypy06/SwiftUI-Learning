//
//  EditView.swift
//  RoutineNote
//
//  Created by 문준민 on 12/7/26.
//

import SwiftUI

struct EditView: View {
    @Environment(\.dismiss) var dismiss
    
    @Binding var routine: Routine
    @State private var draft: Routine
    
    init(routine: Binding<Routine>) {
        self._routine = routine
        
        self._draft = State(initialValue: routine.wrappedValue)
    }
    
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
            .navigationTitle("Edit Routine")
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
                        
                        routine = draft
                        
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        EditView(
            routine: .constant(.testRoutine)
        )
    }
}
