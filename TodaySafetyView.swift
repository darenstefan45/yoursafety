//
//  TodaySafetyView.swift
//  YOURSAFETY
//
//  Created by DAREN STEPHEN on 05/01/2026.
//

import SwiftUI

struct TodaySafetyView: View {

    @AppStorage("selectedRole") private var selectedRoleRaw: String?
    @StateObject private var store = DailySafetyStore()

    private let today = Date()

    private var role: UserRole? {
        UserRole(rawValue: selectedRoleRaw ?? "")
    }

    var body: some View {
        NavigationStack {
            List {
                if let role {
                    Section("Universal Safety") {
                        ForEach(SafetyData.universal) { item in
                            safetyRow(item)
                        }
                    }

                    Section("Role-Specific Safety") {
                        ForEach(SafetyData.items(for: role)) { item in
                            safetyRow(item)
                        }
                    }
                }
            }
            .navigationTitle("Today’s Safety")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Complete Day") {
                        store.completeDay(today)
                    }
                    .disabled(store.isDayCompleted(today))
                }
            }
        }
    }

    @ViewBuilder
    private func safetyRow(_ item: SafetyItem) -> some View {
        let completed = store.isItemCompleted(item.id, on: today)

        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(item.title)
                    .fontWeight(.medium)

                Spacer()

                Image(systemName: completed ? "checkmark.circle.fill" : "circle")
                    .foregroundStyle(completed ? .green : .gray)
            }

            Text("Look for: \(item.lookFor)")
                .font(.caption)
                .foregroundStyle(.secondary)

            Text("Action: \(item.action)")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .contentShape(Rectangle())
        .onTapGesture {
            store.toggle(itemID: item.id, on: today)
        }
    }
}
