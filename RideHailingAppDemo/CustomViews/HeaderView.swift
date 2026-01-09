//
//  HeaderView.swift
//  RideHailingAppDemo
//
//  Created by Suraphel on 1/9/26.
//

import SwiftUI

struct HeaderView: View {
    var body: some View {
        HStack {
            HStack {
                Text("Good evening,")
                    .font(.subheadline)
                    .foregroundColor(.gray)

                Text("Amanda")
                    .font(.title3)
                    .bold()
            }

            Spacer()

            HStack(spacing: 4) {
                Image("award")

                Text("Br 170")
                    .foregroundColor(.black)

                Text("↓")
                    .foregroundColor(.gray)

                Text("(Br 65)")
                    .italic()
                    .foregroundColor(.gray)
            }
            .font(.subheadline)
        }
    }
}
