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
    var image: String
    var completionCount: Int
    var routineColor: RoutineColor
    
    var color: Color {
        routineColor.color
    }
    
    init(title: String, description: String, image: String, completionCount: Int, routineColor: RoutineColor) {
        self.title = title
        self.description = description
        self.image = image
        self.completionCount = completionCount
        self.routineColor = routineColor
    }
    
    static let testRoutine = Routine(
        title: "Test",
        description: "It is Test Routine",
        image: "book",
        completionCount: 1,
        routineColor: .orange
    )
}
