//
//  ColorPickerView.swift
//  RoutineNote
//
//  Created by 문준민 on 12/7/26.
//

import SwiftUI

struct ColorPickerView: View {
    @Binding var routine: Routine
    var body: some View {
        HStack {
            ForEach(RoutineColor.allCases, id: \.self) { color in
                ZStack {
                    Circle()
                        .foregroundStyle(color.color)
                        .padding(2)
                    Circle()
                        .strokeBorder(routine.routineColor == color ? .gray : .clear, lineWidth: 3)
                        .scaleEffect(CGSize(width: 1.2, height: 1.2))
                }
                .onTapGesture {
                    routine.routineColor = color
                }
            }
        }
    }
}

#Preview {
    ColorPickerView(routine: .constant(.testRoutine))
}
