//
//  RoleSelectionView.swift
//  YOURSAFETY
//
//  Created by DAREN STEPHEN on 05/01/2026.
//

import SwiftUI

struct RoleSelectionView: View {
    
    @AppStorage("selectedRole") private var selectedRoleRaw: String = ""
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false
    
    private var selectedRole: UserRole? {
        UserRole(rawValue: selectedRoleRaw)
    }
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                headerView
                
                roleButtonsView
                
                Spacer()
                
                continueButtonView
            }
            .padding()
        }
    }
    
    // MARK: - Subviews (Breaking up complex expressions)
    
    private var headerView: some View {
        VStack(spacing: 8) {
            Text("Select Your Role")
                .font(.title2)
                .fontWeight(.semibold)
            
            Text("Choose your primary responsibility")
                .font(.body)
                .foregroundColor(.secondary)
        }
        .padding(.top, 20)
    }
    
    private var roleButtonsView: some View {
        ScrollView {
            VStack(spacing: 12) {
                ForEach(UserRole.allCases) { role in
                    roleButton(for: role)
                }
            }
        }
    }
    
    private func roleButton(for role: UserRole) -> some View {
        Button {
            selectedRoleRaw = role.rawValue
            hasCompletedOnboarding = true
        } label: {
            HStack {
                Image(systemName: role.icon)
                    .frame(width: 30, height: 30)
                    .foregroundColor(selectedRole == role ? .accentColor : .primary)
                
                Text(role.rawValue)
                    .font(.body)
                    .fontWeight(.medium)
                
                Spacer()
                
                if selectedRole == role {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.accentColor)
                }
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(buttonBackground(for: role))
            .cornerRadius(12)
        }
        .buttonStyle(PlainButtonStyle())
    }
    
    private func buttonBackground(for role: UserRole) -> Color {
        selectedRole == role ? Color.accentColor.opacity(0.1) : Color(.systemGray6)
    }
    
    @ViewBuilder
    private var continueButtonView: some View {
        if selectedRole != nil {
            Button("Continue") {
                hasCompletedOnboarding = true
            }
            .font(.headline)
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.accentColor)
            .cornerRadius(12)
            .padding(.horizontal)
        }
    }
}

// MARK: - Preview
struct RoleSelectionView_Previews: PreviewProvider {
    static var previews: some View {
        RoleSelectionView()
    }
}
