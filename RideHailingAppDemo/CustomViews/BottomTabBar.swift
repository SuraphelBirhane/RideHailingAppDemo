//
//  BottomTabBar.swift
//  RideHailingAppDemo
//
//  Created by Suraphel on 1/9/26.
//

import SwiftUI

struct BottomTabBar: View {
    var body: some View {
        HStack {
            TabItem(icon: "house.fill", title: "Home", active: true, isCustomImage: true)
            Spacer()
            TabItem(icon: "car", title: "Rides")
            Spacer()
            TabItem(icon: "wallet.pass", title: "Wallet")
            Spacer()
            TabItem(icon: "person", title: "Profile")
        }
        .padding()
        .background(Color.white)
    }
}

struct TabItem: View {
    let icon: String
    let title: String
    var active: Bool = false
    var isCustomImage: Bool = false // 👈 new flag for custom image

    var body: some View {
        VStack {
            if isCustomImage {
                Image(icon) // uses asset
                    .resizable()
                    .scaledToFit()
                    .frame(width: 24, height: 24)
                    .foregroundColor(active ? .black : .gray)
            } else {
                Image(systemName: icon)
                    .foregroundColor(active ? .black : .gray)
            }
            
            Text(title)
                .font(.caption)
                .foregroundColor(active ? .black : .gray)
        }
    }
}
