//
//  Routines.swift
//  RoutineNote
//
//  Created by 문준민 on 12/7/26.
//

import Foundation

@Observable
class RoutinesList {
    var routines = [Routine]() {
        didSet {
            save()
        }
    }
    
    init() {
        if let saveRoutines = UserDefaults.standard.data(forKey: "Routines") {
            if let decodedRoutines = try? JSONDecoder().decode([Routine].self, from: saveRoutines) {
                routines = decodedRoutines
                return
            }
        }
        
        routines = []
    }
    
    func save() {
        if let encoded = try? JSONEncoder().encode(routines) {
            UserDefaults.standard.set(encoded, forKey: "Routines")
        }
    }
    
    func deleteRoutine(id: UUID) {
        if let index = routines.firstIndex(where: {$0.id == id}) {
            routines.remove(at: index)
        }
    }
}
