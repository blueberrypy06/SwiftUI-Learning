//
//  Routine.swift
//  RoutineNote
//
//  Created by 문준민 on 12/7/26.
//

import SwiftUI

struct Routine: Identifiable, Codable, Hashable {
    var id = UUID()
    var title: String
    var description: String
    var routineSymbol: RoutineSymbol
    var completionCount: Int
    var routineColor: RoutineColor
    
    var color: Color {
        routineColor.color
    }
    
    var symbol: String {
        routineSymbol.rawValue
    }
    
    init(title: String, description: String, symbol: RoutineSymbol, routineColor: RoutineColor) {
        self.title = title
        self.description = description
        self.routineSymbol = symbol
        self.completionCount = 0
        self.routineColor = routineColor
    }
    
    static let testRoutine = Routine(
        title: "Test",
        description: "It is Test Routine",
        symbol: RoutineSymbol.book,
        routineColor: .orange
    )
}
