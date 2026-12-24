//
//  AppState.swift
//  LIMINAL TEAM · v2.0 Pro
//
//  Trạng thái toàn app: mục đang mở, cấu hình menu (lưu UserDefaults).
//  Không có cổng khoá — mở app là vào thẳng menu.
//

import SwiftUI
import Combine

// MARK: - Cấu hình menu

struct LiminalSettings: Codable, Equatable {
    // AIMBOT
    var aimbot: Bool = true
    var aimScope: Bool = true
    var aimDrag: Bool = false
    var fov: Double = 120
    var smooth: Double = 0.50

    // ESP
    var espBox: Bool = true
    var espLine: Bool = true
    var espName: Bool = true
    var espHP: Bool = true
    var espSkeleton: Bool = true
    var espDistance: Bool = true
    var maxDistance: Double = 300

    // COMBAT
    var noRecoil: Bool = true
    var noSpread: Bool = true
    var fastReload: Bool = true
    var rapidFire: Bool = true
    var oneShot: Bool = false

    // MOVEMENT
    var speedX2: Bool = true
    var ghostMode: Bool = true
    var noClip: Bool = true
    var highJump: Bool = true
    var autoRun: Bool = true

    // Giao diện
    var accentIndex: Int = 0
    var showFOVCircle: Bool = true
    var showWatermark: Bool = true
}

// MARK: - AppState

final class AppState: ObservableObject {

    static let shared = AppState()

    enum Section: String, CaseIterable, Identifiable {
        case home, functions, esp, customize, info, settings

        var id: String { rawValue }

        var title: String {
            switch self {
            case .home: return "Trang Chủ"
            case .functions: return "Chức Năng"
            case .esp: return "ESP"
            case .customize: return "Tùy Chỉnh"
            case .info: return "Thông Tin"
            case .settings: return "Cài Đặt"
            }
        }

        var icon: String {
            switch self {
            case .home: return "house.fill"
            case .functions: return "bolt.fill"
            case .esp: return "eye.fill"
            case .customize: return "slider.horizontal.3"
            case .info: return "info.circle.fill"
            case .settings: return "gearshape.fill"
            }
        }
    }

    @Published var section: Section = .home
    @Published var settings: LiminalSettings = LiminalSettings() {
        didSet { persist() }
    }

    var accent: Color { AccentChoice(rawValue: settings.accentIndex)?.color ?? Neon.violet }
    var accent2: Color { AccentChoice(rawValue: settings.accentIndex)?.second ?? Neon.cyan }

    private static let storeKey = "liminal.team.settings.v2"

    private init() {
        if let data = UserDefaults.standard.data(forKey: Self.storeKey),
           let saved = try? JSONDecoder().decode(LiminalSettings.self, from: data) {
            settings = saved
        } else {
            settings = LiminalSettings()
        }
    }

    private func persist() {
        if let data = try? JSONEncoder().encode(settings) {
            UserDefaults.standard.set(data, forKey: Self.storeKey)
        }
    }

    func resetSettings() {
        settings = LiminalSettings()
    }

    /// Số tính năng đang bật — dùng cho dòng trạng thái ở Trang Chủ.
    var activeCount: Int {
        let s = settings
        let flags = [s.aimbot, s.aimScope, s.aimDrag,
                     s.espBox, s.espLine, s.espName, s.espHP, s.espSkeleton, s.espDistance,
                     s.noRecoil, s.noSpread, s.fastReload, s.rapidFire, s.oneShot,
                     s.speedX2, s.ghostMode, s.noClip, s.highJump, s.autoRun]
        return flags.filter { $0 }.count
    }
}
