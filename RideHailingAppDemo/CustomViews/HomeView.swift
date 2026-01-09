//
//  HomeView.swift
//  RideHailingAppDemo
//
//  Created by Suraphel on 1/9/26.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        VStack(spacing: 16) {
            HeaderView()
            .padding(.top, -30)

            DestinationCard()
            FareOptionsView()
            RecentRidesView()
            WithdrawCard()
            ScanAndGoView()
            Spacer()
        }
        .padding(.horizontal)
        .padding(.top, UIApplication.shared.connectedScenes
            .compactMap { ($0 as? UIWindowScene)?.keyWindow?.safeAreaInsets.top }
            .first ?? 0
        )
        .background(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .fill(Color.white)
                .shadow(
                    color: Color.gray.opacity(0.15),
                    radius: 10,
                    x: 0,
                    y: -2
                )
        )
        .padding(.top, 20)
    }
}
