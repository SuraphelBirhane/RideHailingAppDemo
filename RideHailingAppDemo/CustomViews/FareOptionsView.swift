//
//  FareOptionsView.swift
//  RideHailingAppDemo
//
//  Created by Suraphel on 1/9/26.
//

import SwiftUI

struct FareOptionsView: View {
    var body: some View {
        VStack(alignment: .leading) {
            Text("Explore Moto’s Fare Options")
                .font(.subheadline)
                .foregroundColor(.gray)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    FareCard(title: "Automatic", icon: "im1")
                    FareCard(title: "Flex", icon: "im2")
                    FareCard(title: "Instant", icon: "im3")
                    FareCard(title: "Automatic", icon: "im1")
                }
            }
        }
    }
}

struct FareCard: View {
    let title: String
    let icon: String

    var body: some View {
        VStack(spacing: 8) {
            Image(icon)
                .scaledToFit()
                .frame(width: 60, height: 60) // icon size
                .foregroundColor(.green)

            Text(title)
                .font(.subheadline)
                .bold()
        }
        .frame(width: 80, height: 80) // 👈 equal width & height
        .padding()
        .background(Color.black.opacity(0.02))
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(Color.gray.opacity(0.4), lineWidth: 0.4)
        )
    }
}
