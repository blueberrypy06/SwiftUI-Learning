//
//  Astronaut.swift
//  Moonshot
//
//  Created by 문준민 on 11/29/26.
//

import Foundation

struct Astronaut: Codable, Identifiable, Hashable {
    let id: String
    let name: String
    let description: String
}
