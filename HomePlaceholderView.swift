//
//  HomePlaceholderView.swift
//  YOURSAFETY
//
//  Created by DAREN STEPHEN on 05/01/2026.
//

import SwiftUI

struct HomePlaceholderView: View {

    @AppStorage("selectedRole") private var selectedRoleRaw: String?

    var body: some View {
        VStack(spacing: 20) {

            Image(systemName: "checkmark.seal.fill")
                .font(.system(size: 60))
                .foregroundStyle(.green)

            Text("Onboarding Complete")
                .font(.title3)
                .fontWeight(.semibold)

            Text("Role: \(selectedRoleRaw ?? "Unknown")")
                .foregroundStyle(.secondary)

            // DEV ONLY – remove later
            Button("Reset Onboarding") {
                UserDefaults.standard.set(false, forKey: "hasCompletedOnboarding")
            }
            .padding(.top)
        }
        .padding()
    }
}

