//
//  WithdrawCard.swift
//  RideHailingAppDemo
//
//  Created by Suraphel on 1/9/26.
//

import SwiftUI

struct WithdrawCard: View {
    
    var body: some View {
        HStack(alignment: .bottom) {
            Image("wallet.pass")
                .font(.largeTitle)
                .foregroundColor(.green)
            
            VStack(alignment: .leading) {

                Text("Withdraw cash")
                    .bold()
                
                Text("Get cash from nearby agents")
                    .font(.caption)
                    .foregroundColor(.gray)
                    .lineLimit(2)
                    .fixedSize(horizontal: false, vertical: true)
            }
            
            Spacer()
            
            Image("withdrawButton")
                .resizable()
                .scaledToFit()
                .frame(width: 115, height: 40)
                .padding(EdgeInsets(top: 0, leading: 0, bottom: -5, trailing: 10))
        }
        .padding(.horizontal, 0)
        .padding(.vertical, 15)
        .background(Color.black.opacity(0.02)) // 2% black
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.gray.opacity(0.4), lineWidth: 0.5) // rounded border
        )
    }
}

