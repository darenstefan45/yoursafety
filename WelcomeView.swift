//
//  WelcomeView.swift
//  YOURSAFETY
//
//  Created by DAREN STEPHEN on 05/01/2026.
//

import SwiftUI

struct WelcomeView: View {

    var body: some View {
        NavigationStack {
            VStack(spacing: 32) {

                Spacer()

                Image(systemName: "shield.checkered")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100, height: 100)
                    .foregroundStyle(.blue)

                VStack(spacing: 12) {
                    Text("Safety is everyone’s responsibility")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .multilineTextAlignment(.center)

                    Text("This app helps you protect yourself, others, and equipment by knowing what to look for and how to act.")
                        .font(.body)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }

                Spacer()

                NavigationLink {
                    RoleSelectionView()
                } label: {
                    Text("Continue")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .padding(.horizontal)
            }
            .padding()
        }
    }
}

