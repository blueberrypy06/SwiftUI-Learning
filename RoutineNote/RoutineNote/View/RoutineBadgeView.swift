//
//  RoutineBadgeView.swift
//  RoutineNote
//
//  Created by 문준민 on 12/7/26.
//

import SwiftUI

struct RoutineBadgeView: View {
    @Binding var routine: Routine
    var body: some View {
        ZStack {
            Circle()
                .frame(width: 150, height: 150)
                .foregroundStyle(routine.color)
                .shadow(color: routine.color, radius: 10)
            Image(systemName: routine.symbol)
                .font(.system(size: 80).bold())
                .foregroundStyle(.white)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 20)
    }
}

#Preview {
    RoutineBadgeView(routine: .constant(.testRoutine))
}
