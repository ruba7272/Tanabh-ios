import SwiftUI
import AVFoundation
import Vision

class CameraViewModel: NSObject, ObservableObject {
    @Published var capturedImage: UIImage?
    @Published var isCameraRunning = false
    @Published var isProcessing = false
    @Published var flashMode: AVCaptureDevice.FlashMode = .off
    @Published var error: String?
    
    let captureSession = AVCaptureSession()
    private let photoOutput = AVCapturePhotoOutput()
    private var sessionQueue = DispatchQueue(label: "cameraSessionQueue")
    private var completionHandler: ((String?) -> Void)?
    
    override init() {
        super.init()
        setupCamera()
    }
    
    private func setupCamera() {
        sessionQueue.async {
            self.captureSession.beginConfiguration()
            
            // Set high quality
            if self.captureSession.canSetSessionPreset(.photo) {
                self.captureSession.sessionPreset = .photo
            }
            
            // Setup video input with best quality camera
            guard let videoDevice = AVCaptureDevice.default(.builtInWideAngleCamera,
                                                          for: .video,
                                                          position: .back) else {
                self.handleError("لا يمكن الوصول للكاميرا")
                return
            }
            
            // Configure camera for better quality
            do {
                try videoDevice.lockForConfiguration()
                
                // Enable auto focus
                if videoDevice.isFocusModeSupported(.continuousAutoFocus) {
                    videoDevice.focusMode = .continuousAutoFocus
                }
                
                // Enable auto exposure
                if videoDevice.isExposureModeSupported(.continuousAutoExposure) {
                    videoDevice.exposureMode = .continuousAutoExposure
                }
                
                // Enable auto white balance
                if videoDevice.isWhiteBalanceModeSupported(.continuousAutoWhiteBalance) {
                    videoDevice.whiteBalanceMode = .continuousAutoWhiteBalance
                }
                
                videoDevice.unlockForConfiguration()
            } catch {
                self.handleError("فشل في إعداد الكاميرا")
                return
            }
            
            // Setup video input
            do {
                let videoInput = try AVCaptureDeviceInput(device: videoDevice)
                if self.captureSession.canAddInput(videoInput) {
                    self.captureSession.addInput(videoInput)
                }
            } catch {
                self.handleError("فشل في إعداد مدخلات الكاميرا")
                return
            }
            
            // Setup photo output with high quality
            if self.captureSession.canAddOutput(self.photoOutput) {
                self.captureSession.addOutput(self.photoOutput)
                self.photoOutput.isHighResolutionCaptureEnabled = true
                self.photoOutput.maxPhotoQualityPrioritization = .quality
            }
            
            self.captureSession.commitConfiguration()
            
            // Start preview
            self.startSession()
        }
    }
    
    private func handleError(_ message: String) {
        DispatchQueue.main.async {
            self.error = message
        }
    }
    
    func startSession() {
        sessionQueue.async {
            if !self.captureSession.isRunning {
                self.captureSession.startRunning()
                DispatchQueue.main.async {
                    self.isCameraRunning = true
                }
            }
        }
    }
    
    func stopSession() {
        sessionQueue.async {
            if self.captureSession.isRunning {
                self.captureSession.stopRunning()
                DispatchQueue.main.async {
                    self.isCameraRunning = false
                }
            }
        }
    }
    
    func toggleFlash() {
        flashMode = flashMode == .off ? .on : .off
    }
    
    func capturePhoto(completion: @escaping (String?) -> Void) {
        guard !isProcessing else { return }
        
        isProcessing = true
        completionHandler = completion
        
        let settings = AVCapturePhotoSettings()
        settings.flashMode = flashMode
        
        photoOutput.capturePhoto(with: settings, delegate: self)
    }
    
    private func performTextRecognition(on image: UIImage, completion: @escaping (String?) -> Void) {
        guard let cgImage = image.cgImage else {
            completion(nil)
            return
        }
        
        let requestHandler = VNImageRequestHandler(cgImage: cgImage, options: [:])
        let request = VNRecognizeTextRequest { request, error in
            guard error == nil,
                  let observations = request.results as? [VNRecognizedTextObservation] else {
                completion(nil)
                return
            }
            
            let text = observations.compactMap { $0.topCandidates(1).first?.string }.joined(separator: " ")
            completion(text)
        }
        
        request.recognitionLanguages = ["en-US", "ar"]
        request.recognitionLevel = .accurate
        
        do {
            try requestHandler.perform([request])
        } catch {
            completion(nil)
        }
    }
    
    func setupAndStartCamera() {
        setupCamera()
    }
    
    func focusCamera(at point: CGPoint) {
        sessionQueue.async {
            guard let device = AVCaptureDevice.default(.builtInWideAngleCamera,
                                                     for: .video,
                                                     position: .back) else { return }
            
            do {
                try device.lockForConfiguration()
                
                if device.isFocusPointOfInterestSupported {
                    device.focusPointOfInterest = point
                    device.focusMode = .autoFocus
                }
                
                if device.isExposurePointOfInterestSupported {
                    device.exposurePointOfInterest = point
                    device.exposureMode = .autoExpose
                }
                
                device.unlockForConfiguration()
            } catch {
                print("Error setting focus: \(error.localizedDescription)")
            }
        }
    }
}

extension CameraViewModel: AVCapturePhotoCaptureDelegate {
    func photoOutput(_ output: AVCapturePhotoOutput,
                    didFinishProcessingPhoto photo: AVCapturePhoto,
                    error: Error?) {
        defer {
            DispatchQueue.main.async {
                self.isProcessing = false
            }
        }
        
        if let error = error {
            print("Error capturing photo: \(error.localizedDescription)")
            completionHandler?(nil)
            return
        }
        
        guard let imageData = photo.fileDataRepresentation(),
              let image = UIImage(data: imageData) else {
            completionHandler?(nil)
            return
        }
        
        DispatchQueue.main.async {
            self.capturedImage = image
        }
        
        performTextRecognition(on: image) { [weak self] text in
            DispatchQueue.main.async {
                self?.completionHandler?(text)
            }
        }
    }
}

