//
//  PhotoSaveError.swift
//  MarsLens-V2
//  Created by Janko Leskovac & Kristijan Nincevic


import Foundation
import Photos
import UIKit


enum PhotoSaveError: Error {
    case notLoaded
    case denied
    case saveFailed
}

extension PhotoSaveError {
    var message: String {
        switch self {
        case .notLoaded:
            return "The image is not loaded yet. Please wait."
        case .denied:
            return "Permission denied. Enable photo library access in Settings."
        case .saveFailed:
            return "Failed to save the photo. Please try again."
        }
    }
}



final class PhotoLibrarySaver {

    static func save(image: UIImage, completion: @escaping (Result<Void, Error>) -> Void) {

        func performSave() {
            PHPhotoLibrary.shared().performChanges({
                PHAssetChangeRequest.creationRequestForAsset(from: image)
            }) { success, error in
                DispatchQueue.main.async {
                    if success {
                        completion(.success(()))
                    } else {
                        completion(.failure(error ?? PhotoSaveError.saveFailed))
                    }
                }
            }
        }

        let status = PHPhotoLibrary.authorizationStatus(for: .addOnly)

        switch status {

        case .authorized, .limited:
            performSave()

        case .notDetermined:
            PHPhotoLibrary.requestAuthorization(for: .addOnly) { newStatus in
                DispatchQueue.main.async {
                    if newStatus == .authorized || newStatus == .limited {
                        performSave()
                    } else {
                        completion(.failure(PhotoSaveError.denied))
                    }
                }
            }

        default:
            completion(.failure(PhotoSaveError.denied))
        }
    }
}
