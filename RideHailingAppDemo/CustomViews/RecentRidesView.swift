//
//  RecentRidesView.swift
//  RideHailingAppDemo
//
//  Created by Suraphel on 1/9/26.
//

import SwiftUI

struct RecentRidesView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {

            // Header
            HStack {
                Text("RECENT RIDES")
                    .font(.caption)
                    .foregroundColor(.gray)

                Spacer()

                HStack(spacing: 4) {
                    Text("See all")
                        .font(.caption)
                        .foregroundColor(.gray)
                    Image(systemName: "chevron.right")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
            }


            // Card
            VStack(spacing: 5) {

                RideRow(
                    image: "man1",
                    from: "Mexico Square",
                    to: "Bole Medhanialem",
                    time: "Just now",
                    price: "Br 320"
                )
                .background(.white)
                .padding(.top, -9)
                .padding(.leading, 4.5)
                .padding(.trailing, 4.5)

                RideRow(
                    image: "man2",
                    from: "Bole Intl. Airport",
                    to: "Sar Bet",
                    time: "Today at 04:41 PM",
                    price: "Br 480"
                )
                .background(.white)
                .padding(.bottom, -9)
                .padding(.leading, 4.5)
                .padding(.trailing, 4.5)
            }
            .background(Color.black.opacity(0.02)) // 2% black
            .padding(.vertical, 14)
            .cornerRadius(16)
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Color.gray.opacity(0.4), lineWidth: 0.5)
            )
        }
    }
}

struct RideRow: View {
    let image: String
    let from: String
    let to: String
    let time: String
    let price: String

    var body: some View {
        HStack(spacing: 12) {

            Image(image)
                .resizable()
                .scaledToFill()
                .frame(width: 44, height: 44)
                .clipShape(Circle())

            VStack(alignment: .leading, spacing: 4) {

                HStack(spacing: 6) {
                    Text(from)
                        .font(.system(size: 15, weight: .semibold))
                        .lineLimit(1)

                    Image(systemName: "arrow.right")
                        .font(.caption)
                        .foregroundColor(.gray)

                    Text(to)
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundColor(.gray)
                        .lineLimit(1)
                }

                Text(time)
                    .font(.caption)
                    .foregroundColor(.gray)
            }

            Spacer()

            Text(price)
                .font(.system(size: 15, weight: .semibold))
                .padding(.top, -18)
                .padding(.trailing, -8)
        }
        .padding(.leading, 4)
        .padding(.trailing)
        .padding(.top, 6)
        .padding(.bottom, 6)
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.gray.opacity(0.4), lineWidth: 0.5)
        )
    }
}

