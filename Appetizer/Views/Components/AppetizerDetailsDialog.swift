//
//  AppetizerDetailsDialog.swift
//  Appetizer
//
//  Created by Ohiocheoya Emmanuel on 17/11/2024.
//

import SwiftUI

struct AppetizerDetailsDialog: View {
    @EnvironmentObject var order: Order
    
    let appetizer: Appetizer
    @Binding var isShowingDetail: Bool
    
    var body: some View {
            VStack {
                AppetizerRemoteImage(urlString: appetizer.imageURL)
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 300, height: 225)
                    //.clipShape(RoundedCorner(radius: 20, corners: [.topLeft, .topRight]))
                    //.cornerRadius(.ulpOfOne)
                
                VStack {
                    Text (appetizer.name)
                        .font(.title)
                        .fontWeight(.semibold)
                        .multilineTextAlignment(.center)
                        //.padding(.bottom, 30)
                    
                    Text (appetizer.description)
                        //.frame(width: 250)
                        .font(.body)
                        //.scaledToFit()
                        .multilineTextAlignment(.center)
                        .padding()
                        //.minimumScaleFactor(0.5)
                    
                    HStack(spacing: 30) {
                        
                        NutritionInfo(title: "Calories", value: "\(appetizer.calories)")
                        NutritionInfo(title: "Carbs", value: "\(appetizer.carbs) g")
                        NutritionInfo(title: "Protein", value: "\(appetizer.protein) g")
                        
                    }
                }
                
                Spacer()
                
                Button {
                    order.addToOrderList(appetizer)
                    isShowingDetail = false
                } label: {
                    //APButton(title: "$\(appetizer.price, specifier: "%.2f") - Add to Order")
                    Text("$\(appetizer.price, specifier: "%.2f") - Add to Order")
                }
                .modifier(StandardButtonStyle())
                //.standardButtonStyle()
                .padding(.bottom, 30)

            }
            .background(Color(.systemBackground))
            .frame(width: 300,height: 550)
            .cornerRadius(12)
            .shadow(radius: 40)
            .overlay(alignment: .topTrailing, content: {
                Button{
                    isShowingDetail = false
                } label: {
                    XDismissButton()
                }
            })
        
        
    }
}

#Preview {
    AppetizerDetailsDialog(appetizer: MockData.sampleAppetizer,isShowingDetail: .constant(true))
}

struct NutritionInfo: View {
    let title: String
    let value: String
    var body: some View {
        VStack(spacing: 5) {
            Text(title)
                .font(.caption)
                .fontWeight(.semibold)
            
            Text (value)
                .foregroundColor(.gray)
                .fontWeight(.semibold)
                .italic()
        }
    }
}
