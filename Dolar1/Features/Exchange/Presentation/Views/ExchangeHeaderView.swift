//
//  ExchangeHeaderView.swift
//  Dolar1
//
//  Created by Bartek Hugo on 13/6/26.
//

import SwiftUI

struct ExchangeHeaderView: View {

    let exchangeRateText: String
    let errorText: String?
    let isLoading: Bool

    var body: some View {

        HStack(alignment: .top) {

            VStack(alignment: .leading, spacing: Spacing.xs) {

                Text("Exchange calculator")
                    .font(.condensedBold(FontSize.title))
                    .foregroundStyle(.primary)

                HStack(spacing: Spacing.xs) {

                    Text(exchangeRateText)
                        .font(.condensedBold(FontSize.subtitle))
                        .foregroundStyle(.green)
                        .contentTransition(.numericText())
                        .animation(.spring(), value: exchangeRateText)

                    if let errorText {
                        Text(errorText)
                            .font(.condensedBold(FontSize.subtitle))
                            .foregroundStyle(.red)
                    }
                    if isLoading {
                        ProgressView()
                            .tint(.green)
                            .controlSize(.small)
                    }
                }
            }

            /*
            Spacer()
            // It was in the designs but empty
            Image("")
                .resizable()
                .scaledToFit()
                .frame(width: 64, height: 64)
             */
        }
    }
}
