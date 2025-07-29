//
//  PhotosPermission.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 29/07/25.
//
import Foundation
import Photos

enum PermissionType{
    case galery
}

struct PhotosPermission {
    
    func userPermission(_ permissions: PermissionType){
        switch permissions{
        case .galery:
            PHPhotoLibrary.requestAuthorization(for: .readWrite) { _ in }
        }
    }
    
    func isGalleryPermissionAlowed() -> Bool{
                let status = PHPhotoLibrary.authorizationStatus()
        
                switch status{
                case .authorized:
                    return true
                case .notDetermined:
                    return false
                case .restricted:
                    return true
                case .denied:
                    return false
                case .limited:
                    return true
                default:
                    return false
                }
    }
    
    func galleryPermissionAsked() -> Bool{
        PHPhotoLibrary.authorizationStatus(for: .readWrite) == .notDetermined
    }
    
//    func userPermission(){
//        let status = PHPhotoLibrary.authorizationStatus()
//        
//        switch status{
//        case .notDetermined:
//            PHPhotoLibrary.requestAuthorization{ newStatus in
//                if newStatus == .authorized {
//                    print("Access granted!")
//                } else {
//                    print("Access denied.")
//                }
//            }
//        case .restricted, .denied:
//            print("Access denied or restricted.")
//        case .limited:
//            print("Access limited.")
//        default:
//            print("Unknown authorization status.")
//        }
//    }
}
