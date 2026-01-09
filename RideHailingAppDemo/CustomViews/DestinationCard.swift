//
//  DestinationCard.swift
//  RideHailingAppDemo
//
//  Created by Suraphel on 1/9/26.
//

import SwiftUI

struct DestinationCard: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {

            Text("Where are you off to?")
                .font(.headline)

            // Textfield row
            HStack {
                Text("Enter destination here")
                    .foregroundColor(.gray)

                Spacer()

                Label("Customize", systemImage: "slider.vertical.3")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 10)
                    .background(Color.black.opacity(0.02)) // 2% black
                    .cornerRadius(13.5)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(Color.gray.opacity(0.4), lineWidth: 0.5)
                    )
            }
            .offset(x: 5)
            .frame(height: 48)
            .padding(.horizontal, 12)
            .background(Color.white)
            .cornerRadius(14)
            .overlay(
                RoundedRectangle(cornerRadius: 14)
                    .stroke(Color.gray.opacity(0.3), lineWidth: 0.8)
            )

            // Chips
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    Chip(text: "+ Add new", backgroundColor: .white, isBold: true, alpha: 1.0)
                    Chip(text: "Amala Spot", backgroundColor: .white, isBold: false, alpha: 0.4, imageName:"pin")
                    Chip(text: "Unity Fountain", backgroundColor: .white, isBold: false, alpha: 0.4)
                    Chip(text: "Work", backgroundColor: .white, isBold: false, alpha: 0.4)
                }
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .background(Color.black.opacity(0.02)) // 2% black
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.gray.opacity(0.4), lineWidth: 0.5)
        )
    }
}


struct Chip: View {
    let text: String
    var backgroundColor: Color = (Color.black.opacity(0.02)) // 2% black
    var isBold: Bool = false
    var alpha: Double = 1.0
    var imageName: String? = nil // optional image

    var body: some View {
        HStack(spacing: 4) { // small spacing between image and text
            if let imageName = imageName {
                Image(imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 12, height: 12) // small icon size
            }

            Text(text)
                .font(.caption)
                .fontWeight(isBold ? .bold : .regular)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 6)
        .background(backgroundColor.opacity(alpha))
        .cornerRadius(8)
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(Color.gray.opacity(0.4), lineWidth: 0.4)
        )
    }
}
