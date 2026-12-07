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
    
    @State private var title = ""
    @State private var description = ""
    @State private var routineSymbol: RoutineSymbol = .book
    @State private var routineColor: RoutineColor = .blue
    
    let columns = [
        GridItem(.flexible(), spacing: 15),
        GridItem(.flexible(), spacing: 15),
        GridItem(.flexible(), spacing: 15),
        GridItem(.flexible(), spacing: 15),
        GridItem(.flexible(), spacing: 15)
    ]
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    ZStack {
                        Circle()
                            .frame(width: 150, height: 150)
                            .foregroundStyle(routineColor.color)
                            .shadow(color: routineColor.color, radius: 10)
                        Image(systemName: routineSymbol.rawValue)
                            .font(.system(size: 80).bold())
                            .foregroundStyle(.white)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 20)
                }
                
                // Title TextField
                Section {
                    TextField("Routine title", text:$title)
                        .font(.title3.bold())
                    
                    TextField("Description", text:$description, axis: .vertical)
                        .font(.callout)
                        .foregroundStyle(.secondary)
                        .lineSpacing(4)
                        .lineLimit(3...5)
                }
                
                // Color Picker
                Section {
                    HStack {
                        ForEach(RoutineColor.allCases, id: \.self) { color in
                            ZStack {
                                Circle()
                                    .foregroundStyle(color.color)
                                    .padding(2)
                                Circle()
                                    .strokeBorder(routineColor.color == color.color ? .gray : .clear, lineWidth: 3)
                                    .scaleEffect(CGSize(width: 1.2, height: 1.2))
                            }
                            .onTapGesture {
                                routineColor = color
                            }
                        }
                    }
                }
                
                // Symbol Picker
                Section {
                    HStack {
                        LazyVGrid(columns: columns, spacing: 25) {
                            ForEach(RoutineSymbol.allCases, id: \.self) { symbol in
                                ZStack {
                                    Circle()
                                        .foregroundStyle(.gray.opacity(0.1))
                                        .padding(2)
                                    Image(systemName: symbol.rawValue)
                                        .font(.system(size: 25, weight: .bold))
                                        .frame(width: 45, height: 45)
                                    Circle()
                                        .strokeBorder(routineSymbol == symbol ? .gray : .clear, lineWidth: 3)
                                        .scaleEffect(CGSize(width: 1.2, height: 1.2))
                                }
                                .onTapGesture {
                                    routineSymbol = symbol
                                }
                            }
                        }
                    }
                    .padding(.vertical, 15)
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
                        guard !title.isEmpty else { return }
                        
                        let newRoutine = Routine(
                            title: title,
                            description: description,
                            symbol: routineSymbol,
                            routineColor: routineColor
                        )
                        
                        routinesList.routines.append(newRoutine)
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
