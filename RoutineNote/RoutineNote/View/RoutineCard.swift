//
//  RoutineCard.swift
//  RoutineNote
//
//  Created by 문준민 on 12/7/26.
//

import SwiftUI

struct RoutineCard: View {
    let routine: Routine
    
    var body: some View {
        HStack(spacing:0) {
            Image(systemName: routine.image)
                .font(.title.bold())
                .foregroundStyle(routine.color)
                .frame(width: 60, height: 60)
                .background(.white)
                .clipShape(.rect(cornerRadius: 20))
                .padding(.horizontal, 10)
                .padding(.vertical)
            VStack(alignment: .leading) {
                Text(routine.title)
                    .font(.title2.bold())
                Text("\(routine.completionCount) times")
                    .font(.caption)
            }
            .foregroundStyle(.white)
            Spacer()
            Image(systemName: "greaterthan")
                .font(.title3.bold())
                .foregroundStyle(.gray)
                .padding(.horizontal, 20)
        }
        .background(routine.color)
        .clipShape(.rect(cornerRadius: 20))
        .overlay {
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.black, lineWidth: 2.5)
        }
        .padding(.horizontal)
    }
}

#Preview {
    RoutineCard(routine: Routine.testRoutine)
}
