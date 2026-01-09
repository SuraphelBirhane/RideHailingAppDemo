//
//  ContentView.swift
//  DemoApp2
//
//  Created by Suraphel on 1/8/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(spacing: 0) {

            // Scrollable content
            ScrollView(showsIndicators: false) {
                VStack(spacing: 8) {

                    // Top bar
                    HStack {
                        Button(action: {}) {
                            Image("btnimg")
                                .scaledToFill()
                                .frame(width: 20, height: 20)
                                .frame(width: 45, height: 45)
                                .background(Color.white)
                                .clipShape(.buttonBorder)
                                .shadow(color: .black.opacity(0.2), radius: 6, x: 0, y: 3)
                        }
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(Color.white.opacity(0.4), lineWidth: 0.5)
                        )

                        Spacer()

                        Button(action: {}) {
                            Image("btnimg2")
                                .scaledToFill()
                                .frame(width: 20, height: 20)
                                .frame(width: 45, height: 45)
                                .background(
                                    Color(.sRGB,
                                          red: 229/255,
                                          green: 229/255,
                                          blue: 229/255,
                                          opacity: 8/255)
                                )
                                .clipShape(.buttonBorder)
                                .shadow(color: .black.opacity(0.2), radius: 6, x: 0, y: 3)
                        }
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(Color.gray.opacity(0.4), lineWidth: 0.5)
                        )
                    }
                    .padding(.horizontal)
                    .padding(.top)

                    HomeView()
                }
                .padding(.top, -3)
            }

            // Fixed tab bar
            BottomTabBar()
                .background(Color.white)
                .shadow(color: .black.opacity(0.08), radius: 8, x: 0, y: -2)
        }
        .background(Color(.systemGroupedBackground))
    }
}

#Preview {
    ContentView()
}
