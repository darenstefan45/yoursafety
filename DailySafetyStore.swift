//
//  DailySafetyStore.swift
//  YOURSAFETY
//
//  Created by DAREN STEPHEN on 05/01/2026.
//

import Foundation
import Combine

final class DailySafetyStore: ObservableObject {

    @Published private(set) var records: [String: DayRecord] = [:]

    private let storageKey = "dailySafetyRecords"

    init() {
        load()
    }

    // MARK: - Public API

    func record(for date: Date) -> DayRecord {
        let key = dateKey(for: date)

        if let record = records[key] {
            return record
        }

        let newRecord = DayRecord(
            id: key,
            date: startOfDay(date),
            completedItemIDs: [],
            isCompleted: false
        )

        records[key] = newRecord
        save()
        return newRecord
    }

    func toggle(itemID: UUID, on date: Date) {
        let key = dateKey(for: date)
        var record = record(for: date)

        if record.completedItemIDs.contains(itemID) {
            record.completedItemIDs.remove(itemID)
        } else {
            record.completedItemIDs.insert(itemID)
        }

        records[key] = record
        save()
    }

    func completeDay(_ date: Date) {
        let key = dateKey(for: date)
        var record = record(for: date)
        record.isCompleted = true
        records[key] = record
        save()
    }

    func isItemCompleted(_ itemID: UUID, on date: Date) -> Bool {
        let key = dateKey(for: date)
        return records[key]?.completedItemIDs.contains(itemID) ?? false
    }

    func isDayCompleted(_ date: Date) -> Bool {
        let key = dateKey(for: date)
        return records[key]?.isCompleted ?? false
    }

    // MARK: - Persistence

    private func save() {
        guard let data = try? JSONEncoder().encode(records) else { return }
        UserDefaults.standard.set(data, forKey: storageKey)
    }

    private func load() {
        guard
            let data = UserDefaults.standard.data(forKey: storageKey),
            let decoded = try? JSONDecoder().decode([String: DayRecord].self, from: data)
        else { return }

        records = decoded
    }

    // MARK: - Helpers

    private func dateKey(for date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.string(from: date)
    }

    private func startOfDay(_ date: Date) -> Date {
        Calendar.current.startOfDay(for: date)
    }
}
