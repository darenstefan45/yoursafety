//
//  SafetyItem.swift
//  YOURSAFETY
//
//  Created by DAREN STEPHEN on 05/01/2026.
//

import Foundation

struct SafetyItem: Identifiable, Codable {
    let id: UUID
    let title: String
    let lookFor: String
    let action: String
}



