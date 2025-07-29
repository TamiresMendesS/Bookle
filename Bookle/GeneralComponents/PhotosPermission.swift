//
//  PhotosPermission.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 29/07/25.
//
import SwiftUI
import Photos

struct PhotosPermission {
    func userPermission(){
        let status = PHPhotoLibrary.authorizationStatus()
        
        switch status{
        case .notDetermined:
            PHPhotoLibrary.requestAuthorization{ newStatus in
                if newStatus == .authorized {
                    print("Access granted!")
                } else {
                    print("Access denied.")
                }
            }
        case .restricted, .denied:
            print("Access denied or restricted.")
        case .limited:
            print("Access limited.")
        default:
            print("Unknown authorization status.")
        }
    }
}
