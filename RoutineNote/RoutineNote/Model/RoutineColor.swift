//
//  CodableColor.swift
//  RoutineNote
//
//  Created by 문준민 on 12/7/26.
//

import SwiftUI

enum RoutineColor: String, Codable, CaseIterable {
    case red
    case orange
    case yellow
    case green
    case blue
    case purple

    var color: Color {
        switch self {
        case .red: .red
        case .orange: .orange
        case .yellow: .yellow
        case .green: .green
        case .blue: .blue
        case .purple: .purple
        }
    }
}
