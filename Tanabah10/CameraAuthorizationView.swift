import SwiftUI
import AVFoundation

struct CameraAuthorizationView: View {
    @State private var authorizationStatus = AVCaptureDevice.authorizationStatus(for: .video)
    let onAuthorized: () -> Void
    
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "camera.fill")
                .font(.system(size: 60))
                .foregroundColor(.blue)
            
            Text("السماح باستخدام الكاميرا")
                .font(.title2)
                .bold()
            
            Text("يحتاج التطبيق إلى إذن استخدام الكاميرا للتمكن من مسح المنتجات")
                .multilineTextAlignment(.center)
                .foregroundColor(.gray)
                .padding(.horizontal)
            
            switch authorizationStatus {
            case .notDetermined:
                Button(action: requestAccess) {
                    Text("السماح للكاميرا")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(10)
                }
                .padding(.horizontal)
                
            case .denied, .restricted:
                VStack(spacing: 10) {
                    Text("تم رفض إذن الكاميرا")
                        .foregroundColor(.red)
                    
                    Button(action: openSettings) {
                        Text("فتح الإعدادات")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .cornerRadius(10)
                    }
                    .padding(.horizontal)
                }
                
            case .authorized:
                Text("تم السماح بنجاح")
                    .foregroundColor(.green)
                    .onAppear(perform: onAuthorized)
                
            @unknown default:
                Text("حالة غير معروفة")
                    .foregroundColor(.orange)
            }
        }
        .padding()
    }
    
    private func requestAccess() {
        AVCaptureDevice.requestAccess(for: .video) { granted in
            DispatchQueue.main.async {
                authorizationStatus = granted ? .authorized : .denied
            }
        }
    }
    
    private func openSettings() {
        if let url = URL(string: UIApplication.openSettingsURLString) {
            UIApplication.shared.open(url)
        }
    }
} 