//
//  ScannerView.swift
//  Tanabah10
//
//

import SwiftUI
import AVFoundation

struct ScannerView: View {
    @StateObject private var viewModel = CameraViewModel()
    @EnvironmentObject var appState: AppState
    @State private var showingResult = false
    @State private var scannedText = ""
    @State private var isSafeProduct = false
    @State private var showingAuthorizationView = true
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        Group {
            if showingAuthorizationView {
                CameraAuthorizationView {
                    showingAuthorizationView = false
                    viewModel.setupAndStartCamera()
                }
            } else {
                ZStack {
                    if viewModel.isCameraRunning {
                        CameraPreviewView(session: viewModel.captureSession)
                            .ignoresSafeArea()
                            .gesture(
                                TapGesture()
                                    .onEnded { _ in
                                        handleFocus()
                                    }
                            )
                    }
                    
                    // UI Overlay
                    VStack {
                        if viewModel.isProcessing {
                            ProgressView()
                                .progressViewStyle(CircularProgressViewStyle(tint: .white))
                                .scaleEffect(1.5)
                        }
                        
                        Spacer()
                        
                        // Scanning Frame
                        CameraCrosshairView(color: .white)
                            .frame(width: 250, height: 250)
                        
                        Spacer()
                        
                        // Controls
                        HStack(spacing: 50) {
                            // Flash Toggle
                            Button(action: { viewModel.toggleFlash() }) {
                                Image(systemName: viewModel.flashMode == .on ? "bolt.fill" : "bolt.slash.fill")
                                    .font(.system(size: 25))
                                    .foregroundColor(.white)
                            }
                            
                            // Capture Button
                            Button(action: { scanProduct() }) {
                                Circle()
                                    .fill(Color.white)
                                    .frame(width: 70, height: 70)
                                    .overlay(
                                        Circle()
                                            .stroke(Color.white.opacity(0.3), lineWidth: 2)
                                            .frame(width: 80, height: 80)
                                    )
                            }
                            .disabled(viewModel.isProcessing)
                        }
                        .padding(.bottom, 30)
                    }
                }
            }
        }
        .sheet(isPresented: $showingResult) {
            ScanResultView(
                productName: scannedText,
                isSafe: isSafeProduct,
                allergyType: appState.selectedAllergy
            )
        }
        .alert("خطأ", isPresented: .constant(viewModel.error != nil)) {
            Button("حسناً", role: .cancel) {
                viewModel.error = nil
                dismiss()
            }
        } message: {
            if let error = viewModel.error {
                Text(error)
            }
        }
        .onDisappear {
            viewModel.stopSession()
        }
    }
    
    private func scanProduct() {
        viewModel.capturePhoto { detectedText in
            guard let text = detectedText, !text.isEmpty else { return }
            
            scannedText = text
            isSafeProduct = !appState.selectedAllergy.keywords.contains { keyword in
                text.lowercased().contains(keyword.lowercased())
            }
            
            appState.addToHistory(product: text, isSafe: isSafeProduct)
            showingResult = true
        }
    }
    
    private func handleFocus() {
        // Add visual feedback for focus point
        // This could be a small circle animation at the tap location
        let center = CGPoint(x: 0.5, y: 0.5) // Default to center
        viewModel.focusCamera(at: center)
    }
}

/// **Overlay for Scan Results**
struct ResultOverlayView: View {
    let scanResult: String
    let isSafe: Bool
    @Binding var showResult: Bool
    let addToFavorites: () -> Void

    var body: some View {
        VStack {
            Text(scanResult)
                .foregroundColor(.white)
                .padding()
                .background(isSafe ? Color.green : Color.red)
                .cornerRadius(10)

            if isSafe {
                FavoriteAlertView(
                    isPresented: $showResult,
                    onAddToFavorites: addToFavorites,
                    onBackToHome: { showResult = false }
                )
            }
        }
    }
}
