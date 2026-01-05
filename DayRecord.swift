//
//  DayRecord.swift
//  YOURSAFETY
//
//  Created by DAREN STEPHEN on 05/01/2026.
//

import Foundation

struct DayRecord: Identifiable, Codable {
    let id: String           // yyyy-MM-dd
    let date: Date
    var completedItemIDs: Set<UUID>
    var isCompleted: Bool
}

