import SwiftUI

struct ScanResultView: View {
    let productName: String
    let isSafe: Bool
    let allergyType: AllergyType
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: isSafe ? "checkmark.circle.fill" : "xmark.circle.fill")
                .font(.system(size: 60))
                .foregroundColor(isSafe ? .green : .red)
            
            Text(isSafe ? "المنتج آمن" : "تحذير!")
                .font(.title)
                .bold()
            
            Text(productName)
                .font(.headline)
            
            if !isSafe {
                Text("يحتوي على \(allergyType.arabicName)")
                    .foregroundColor(.red)
            }
            
            if isSafe {
                Button(action: {
                    appState.addToFavorites(productName)
                    dismiss()
                }) {
                    Text("حفظ في المفضلة")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(10)
                }
                .padding(.horizontal)
            }
            
            Button(action: {
                dismiss()
            }) {
                Text("مسح منتج آخر")
                    .font(.headline)
                    .foregroundColor(.blue)
            }
        }
        .padding()
    }
} 