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
    
    var body: some View {
        NavigationStack {
            VStack {
                
            }
            .navigationTitle("New Routine")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button(role: .confirm) {
                        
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
