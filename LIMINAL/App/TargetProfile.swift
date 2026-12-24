//
//  TargetProfile.swift
//  LIMINAL TEAM · v2.0 Pro
//
//  Hồ sơ game đích — đọc từ gói Free Fire 1.135.1 (fluorite.zip) ngày 24/12/2026.
//  Dùng để dò tiến trình, tìm image và nhận diện đúng phiên bản.
//

import Foundation

struct TargetProfile {

    let name: String
    let bundleID: String
    let executable: String
    let version: String
    let build: String
    let minimumOS: String
    let unityVersion: String
    let scriptingBackend: String
    let mainImages: [String]
    let bundledFrameworks: [String]
    let metadataPath: String

    static let freeFire = TargetProfile(
        name: "Free Fire",
        bundleID: "com.dts.freefireth",
        executable: "FreeFire",
        version: "1.135.1",
        build: "2019121487",
        minimumOS: "15.0",
        unityVersion: "2018.4",
        scriptingBackend: "IL2CPP",
        mainImages: ["FreeFire", "UnityFramework"],
        bundledFrameworks: ["UnityFramework", "DataDomeSDK"],
        metadataPath: "Data/Managed/Metadata/global-metadata.dat"
    )

    /// Tên image ưu tiên khi giải symbol.
    var preferredImage: String { "UnityFramework" }
}
