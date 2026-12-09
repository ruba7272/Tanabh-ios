//
//  ContentView.swift
//  Tanabah10
//
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        NavigationView {
            VStack(spacing: 30) {
                Text("مرحباً بك في تطبيق تنبه")
                    .font(.largeTitle)
                    .multilineTextAlignment(.center)
                    .padding()
                
                AllergySelectionView(selectedAllergy: $appState.selectedAllergy)
                
                NavigationLink(destination: ScannerView()) {
                    HStack {
                        Image(systemName: "camera.fill")
                        Text("ابدأ المسح")
                    }
                    .font(.headline)
                    .padding()
                    .frame(width: 200)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                }
                
                if !appState.scannedHistory.isEmpty {
                    NavigationLink(destination: HistoryView()) {
                        HStack {
                            Image(systemName: "clock.fill")
                            Text("سجل المنتجات")
                        }
                        .font(.headline)
                        .padding()
                        .frame(width: 200)
                        .foregroundColor(.blue)
                    }
                }
                
                NavigationLink(destination: FavoritesView()) {
                    HStack {
                        Image(systemName: "star.fill")
                        Text("المفضلة")
                    }
                    .font(.headline)
                    .padding()
                    .frame(width: 200)
                    .foregroundColor(.yellow)
                }
            }
            .navigationBarTitle("الرئيسية", displayMode: .large)
        }
    }
}

struct AllergySelectionView: View {
    @Binding var selectedAllergy: AllergyType
    
    var body: some View {
        VStack(alignment: .center, spacing: 10) {
            Text("اختر نوع الحساسية:")
                .font(.headline)
            
            ForEach(AllergyType.allCases, id: \.self) { allergyType in
                Button(action: {
                    selectedAllergy = allergyType
                }) {
                    HStack {
                        Text(allergyType.arabicName)
                        if selectedAllergy == allergyType {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundColor(.blue)
                        }
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(selectedAllergy == allergyType ? Color.blue.opacity(0.1) : Color.clear)
                    .cornerRadius(10)
                }
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}

