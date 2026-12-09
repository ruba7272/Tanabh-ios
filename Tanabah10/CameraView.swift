//
//  CameraView.swift
//  Tanabah10
//
//

import SwiftUI
import AVFoundation

struct CameraView: UIViewControllerRepresentable {
    @Binding var image: UIImage?
    @Binding var isCameraActive: Bool
    @Binding var isFlashOn: Bool
    var selectedAllergy: AllergyType
    var scanResultCallback: (String, Bool) -> Void

    func makeUIViewController(context: Context) -> CameraViewController {
        let cameraVC = CameraViewController()
        cameraVC.delegate = context.coordinator
        cameraVC.isFlashOn = isFlashOn
        cameraVC.selectedAllergy = selectedAllergy
        cameraVC.scanResultCallback = scanResultCallback
        return cameraVC
    }

    func updateUIViewController(_ uiViewController: CameraViewController, context: Context) {
        uiViewController.isFlashOn = isFlashOn
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    class Coordinator: NSObject, CameraViewControllerDelegate {
        let parent: CameraView

        init(_ parent: CameraView) {
            self.parent = parent
        }

        func didCaptureImage(_ image: UIImage) {
            parent.image = image
            parent.isCameraActive = false
        }
    }
}
