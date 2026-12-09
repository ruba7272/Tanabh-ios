import SwiftUI
struct HistoryView: View {
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        List {
            ForEach(appState.scannedHistory) { product in
                HStack {
                    VStack(alignment: .leading) {
                        Text(product.name)
                            .font(.headline)
                        Text("نوع الحساسية: \(product.allergyType.arabicName)")
                            .font(.subheadline)
                        Text(formatDate(product.date))
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                    
                    Spacer()
                    
                    Image(systemName: product.isSafe ? "checkmark.circle.fill" : "xmark.circle.fill")
                        .foregroundColor(product.isSafe ? .green : .red)
                }
                .padding(.vertical, 5)
            }
        }
        .navigationBarTitle("سجل المنتجات", displayMode: .large)
    }
    
    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ar")
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
} 
