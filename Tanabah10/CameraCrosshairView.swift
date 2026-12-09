//
//  CameraCrosshairView.swift
//  Tanabah10
//
//

import SwiftUI

struct CameraCrosshairView: View {
    var color: Color // لون المربع (أخضر للمنتج الآمن، أبيض للحالة العادية)

    var body: some View {
        ZStack {
            // رسم الزوايا الأربعة
            ForEach(0..<4, id: \.self) { index in
                let rotation = Double(index) * 90
                RoundedRectangle(cornerRadius: 4)
                    .trim(from: 0.6, to: 0.65) // اقتصاص لجعل الخطوط فقط في الزوايا
                    .stroke(color, style: StrokeStyle(lineWidth: 5, lineCap: .round))
                    .rotationEffect(.degrees(rotation))
            }
            
            // خط المسح المتحرك
            Rectangle()
                .fill(color.opacity(0.7))
                .frame(width: 200, height: 3)
                .offset(y: -50)
                .animation(Animation.linear(duration: 1).repeatForever(autoreverses: true))
        }
        .frame(width: 250, height: 250) // حجم المربع الكلي
    }
}

#Preview {
    CameraCrosshairView(color: .white) // جربه مع ألوان مختلفة
}
