//
//  FavoriteAlertView.swift
//  Tanabah10
//
//

import SwiftUI

struct FavoriteAlertView: View {
    @Binding var isPresented: Bool
    var onAddToFavorites: () -> Void
    var onBackToHome: () -> Void

    var body: some View {
        if isPresented {
            ZStack {
                // خلفية شفافة
                Color.black.opacity(0.4)
                    .edgesIgnoringSafeArea(.all)

                VStack(spacing: 20) {
                    Text("هل تريد إضافة هذا المنتج\nإلى المفضلة؟")
                        .multilineTextAlignment(.center)
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(.black)
                        .padding(.top, 15)

                    // زر الإضافة إلى المفضلة
                    Button(action: {
                        onAddToFavorites()
                        isPresented = false
                    }) {
                        Text("إضافة للمفضلة")
                            .font(.system(size: 18, weight: .bold))
                            .foregroundColor(.white)
                            .frame(width: 200, height: 45)
                            .background(Color.blue)
                            .cornerRadius(25)
                    }

                    // زر الرجوع إلى الصفحة الرئيسية
                    Button(action: {
                        onBackToHome()
                        isPresented = false
                    }) {
                        Text("العودة للرئيسية")
                            .font(.system(size: 18, weight: .medium))
                            .foregroundColor(.black)
                            .frame(width: 200, height: 45)
                            .background(Color.white)
                            .cornerRadius(25)
                            .overlay(
                                RoundedRectangle(cornerRadius: 25)
                                    .stroke(Color.gray, lineWidth: 1)
                            )
                    }
                }
                .padding()
                .frame(width: 320)
                .background(Color.white)
                .cornerRadius(20)
                .shadow(radius: 10)
            }
        }
    }
}

#Preview {
    FavoriteAlertView(isPresented: .constant(true), onAddToFavorites: {}, onBackToHome: {})
}
