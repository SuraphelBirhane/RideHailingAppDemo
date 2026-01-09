//
//  ScanAndGoView.swift
//  RideHailingAppDemo
//
//  Created by Suraphel on 1/9/26.
//

import SwiftUI

struct ScanAndGoView: View {
    var body: some View {
        HStack {
            Image(systemName: "qrcode")
                .font(.title)
            
            Text("Moto Scan and Go")
                .bold()
            
            Spacer()
            
            Text("Learn More ->")
                .font(.subheadline)
                .foregroundColor(.green)
                .padding(.horizontal, 10)
                .padding(.vertical, 10)
                .background(Color.black.opacity(0.02)) // 2% black
                .cornerRadius(13.5)
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.green.opacity(0.4), lineWidth: 0.5)
                )
        }
        .padding()
        .background(Color.black.opacity(0.02)) // 2% black
        .cornerRadius(16)
    }
}
