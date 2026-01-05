//
//  SafetyData.swift
//  YOURSAFETY
//
//  Created by DAREN STEPHEN on 05/01/2026.
//

import Foundation

enum SafetyData {

    // MARK: - Universal (Everyone)
    static let universal: [SafetyItem] = [
        SafetyItem(
            id: UUID(),
            title: "PPE Compliance",
            lookFor: "All personnel wearing correct PPE",
            action: "Stop work until PPE is corrected"
        ),
        SafetyItem(
            id: UUID(),
            title: "Situational Awareness",
            lookFor: "Awareness of moving equipment and people",
            action: "Pause work and reassess surroundings"
        ),
        SafetyItem(
            id: UUID(),
            title: "No Mobile Usage While Driving",
            lookFor: "Drivers using mobile phones",
            action: "Stop vehicle and enforce policy"
        )
    ]

    // MARK: - Role Specific
    static func items(for role: UserRole) -> [SafetyItem] {
        switch role {

        case .trafficMarshal:
            return [
                SafetyItem(
                    id: UUID(),
                    title: "Beacon Light ON",
                    lookFor: "Tractors operating without beacon lights",
                    action: "Stop movement until beacon is functional"
                ),
                SafetyItem(
                    id: UUID(),
                    title: "Dolly Limit",
                    lookFor: "More than 6 dollies attached to a tractor",
                    action: "Reduce dollies to allowed limit"
                ),
                SafetyItem(
                    id: UUID(),
                    title: "Traffic Flow",
                    lookFor: "Congestion or unsafe traffic behavior",
                    action: "Control flow and report if unresolved"
                )
            ]

        case .warehouseSupervisor:
            return [
                SafetyItem(
                    id: UUID(),
                    title: "Unblocked Walkways",
                    lookFor: "Obstructed walkways or emergency exits",
                    action: "Clear immediately and escalate if repeated"
                ),
                SafetyItem(
                    id: UUID(),
                    title: "Equipment Separation",
                    lookFor: "Unsafe distance between forklifts and people",
                    action: "Stop operation and re-establish safe distance"
                )
            ]

        case .safetyOfficer:
            return [
                SafetyItem(
                    id: UUID(),
                    title: "Incident Follow-up",
                    lookFor: "Unresolved incidents or near misses",
                    action: "Investigate and close with corrective action"
                ),
                SafetyItem(
                    id: UUID(),
                    title: "Safety Audits",
                    lookFor: "Repeated unsafe behaviors",
                    action: "Conduct audit and enforce controls"
                )
            ]
        }
    }
}
