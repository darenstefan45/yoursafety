//
//  UserRole.swift
//  YOURSAFETY
//
//  Created by DAREN STEPHEN on 05/01/2026.
//

import SwiftUI

enum UserRole: String, CaseIterable, Identifiable {
    case safetyOfficer = "Safety Officer"
    case trafficMarshal = "Traffic Marshal"
    case warehouseSupervisor = "Warehouse Supervisor"
    
    var id: String { rawValue }
    
    var icon: String {
        switch self {
        case .safetyOfficer: return "shield.lefthalf.filled"
        case .trafficMarshal: return "trafficlight"
        case .warehouseSupervisor: return "building.columns.fill"
        }
    }
    
    // Optional: Add color or other properties
    var color: Color {
        switch self {
        case .safetyOfficer: return .blue
        case .trafficMarshal: return .orange
        case .warehouseSupervisor: return .green
        }
    }
}
