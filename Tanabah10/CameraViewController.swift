//
//  CameraViewController.swift
//  Tanabah10
//
//

import UIKit
import AVFoundation
import Vision

protocol CameraViewControllerDelegate: AnyObject {
    func didCaptureImage(_ image: UIImage)
}

class CameraViewController: UIViewController {
    weak var delegate: CameraViewControllerDelegate?
    var isFlashOn: Bool = false
    var selectedAllergy: AllergyType = .none
    var scanResultCallback: ((String, Bool) -> Void)?

    override func viewDidLoad() {
        super.viewDidLoad()
        setupCamera()
    }

    private func setupCamera() {
        // إعداد الكاميرا
    }

    func capturePhoto() {
        let settings = AVCapturePhotoSettings()
        settings.flashMode = isFlashOn ? .on : .off
        // التقاط الصورة ومعالجتها
    }

    func processDetectedText(_ text: String) {
        let isSafe = !selectedAllergy.keywords.contains { text.lowercased().contains($0) }
        scanResultCallback?(text, isSafe)

        if isSafe {
            NotificationCenter.default.post(name: NSNotification.Name("SafeProductDetected"), object: nil)
        }
    }
}
