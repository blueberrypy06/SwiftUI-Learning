//
//  SymbolPickerView.swift
//  RoutineNote
//
//  Created by 문준민 on 12/7/26.
//

import SwiftUI

struct SymbolPickerView: View {
    @Binding var routine: Routine
    
    let columns = [
        GridItem(.flexible(), spacing: 15),
        GridItem(.flexible(), spacing: 15),
        GridItem(.flexible(), spacing: 15),
        GridItem(.flexible(), spacing: 15),
        GridItem(.flexible(), spacing: 15)
    ]
    
    var body: some View {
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
                        .strokeBorder(routine.routineSymbol == symbol ? .gray : .clear, lineWidth: 3)
                        .scaleEffect(CGSize(width: 1.2, height: 1.2))
                }
                .onTapGesture {
                    routine.routineSymbol = symbol
                }
            }
        }
        .padding(.vertical, 15)
    }
}

#Preview {
    SymbolPickerView(routine: .constant(.testRoutine))
}
