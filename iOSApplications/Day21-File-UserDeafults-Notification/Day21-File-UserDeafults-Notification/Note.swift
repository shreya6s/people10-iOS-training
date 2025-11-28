//
//  Note.swift
//  Day21-File-UserDeafults-Notification
//
//  Created by Shreya Sunil on 15/11/25.
//

import Foundation

struct Note: Codable {
    var id: Int       // unique identifier
    var text: String
    var date: Date        // for sorting
}

