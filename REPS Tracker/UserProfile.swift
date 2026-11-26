//
//  UserProfile.swift
//  REPS Tracker
//
//  Created by Neelesh Kamkolkar on 7/11/25.
//


import Foundation
import SwiftData

@Model
class UserProfile {
    @Attribute(.unique) var id: UUID
    var name: String
    var email: String?

    init(id: UUID = UUID(), name: String, email: String? = nil) {
        self.id = id
        self.name = name
        self.email = email
    }
}
