//
//  Theme.swift
//  LIMINAL TEAM · v2.0 Pro
//
//  Bảng màu + nền + gradient dùng chung. Tông tím/lam neon theo ảnh thiết kế.
//

import SwiftUI

enum Neon {
    static let bg = Color(hex: 0x07050F)
    static let bgMid = Color(hex: 0x120A2C)
    static let panel = Color(hex: 0x150E2E)
    static let panelHi = Color(hex: 0x1E1443)
    static let purple = Color(hex: 0x8B5CF6)
    static let violet = Color(hex: 0xA855F7)
    static let cyan = Color(hex: 0x22D3EE)
    static let pink = Color(hex: 0xE879F9)
    static let text = Color(hex: 0xF2EEFF)
    static let textDim = Color(hex: 0x9F96C4)
    static let ok = Color(hex: 0x34D399)
    static let warn = Color(hex: 0xFBBF24)
    static let bad = Color(hex: 0xF87171)
    static let stroke = Color(hex: 0x6D4FD8)
}

extension Color {
    init(hex: UInt32, alpha: Double = 1.0) {
        let r = Double((hex >> 16) & 0xFF) / 255.0
        let g = Double((hex >> 8) & 0xFF) / 255.0
        let b = Double(hex & 0xFF) / 255.0
        self.init(.sRGB, red: r, green: g, blue: b, opacity: alpha)
    }
}

enum AccentChoice: Int, CaseIterable, Identifiable {
    case violet = 0
    case cyan = 1
    case pink = 2
    case gold = 3

    var id: Int { rawValue }

    var color: Color {
        switch self {
        case .violet: return Neon.violet
        case .cyan: return Neon.cyan
        case .pink: return Neon.pink
        case .gold: return Color(hex: 0xF5C451)
        }
    }

    var second: Color {
        switch self {
        case .violet: return Neon.cyan
        case .cyan: return Neon.violet
        case .pink: return Neon.violet
        case .gold: return Neon.pink
        }
    }

    var title: String {
        switch self {
        case .violet: return "Tím Neon"
        case .cyan: return "Lam Băng"
        case .pink: return "Hồng Laser"
        case .gold: return "Vàng Hoàng Gia"
        }
    }
}

struct LiminalBackground: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color(hex: 0x0A0618), Color(hex: 0x140B30), Color(hex: 0x07050F)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            Circle()
                .fill(Neon.purple.opacity(0.30))
                .frame(width: 340, height: 340)
                .blur(radius: 100)
                .offset(x: -130, y: -240)
            Circle()
                .fill(Neon.cyan.opacity(0.20))
                .frame(width: 280, height: 280)
                .blur(radius: 90)
                .offset(x: 150, y: 300)
            GridOverlay()
                .opacity(0.060)
        }
        .ignoresSafeArea()
    }
}

/// Lưới mờ cho nền, kiểu bản đồ số.
struct GridOverlay: View {
    private func gridPath(size: CGSize) -> Path {
        let step: CGFloat = 34
        var path = Path()
        var x: CGFloat = 0
        while x <= size.width {
            path.move(to: CGPoint(x: x, y: 0))
            path.addLine(to: CGPoint(x: x, y: size.height))
            x += step
        }
        var y: CGFloat = 0
        while y <= size.height {
            path.move(to: CGPoint(x: 0, y: y))
            path.addLine(to: CGPoint(x: size.width, y: y))
            y += step
        }
        return path
    }

    var body: some View {
        GeometryReader { geo in
            gridPath(size: geo.size)
                .stroke(Neon.cyan, lineWidth: 0.5)
        }
    }
}

struct PanelBackground: View {
    var accent: Color = Neon.purple

    var body: some View {
        RoundedRectangle(cornerRadius: 16, style: .continuous)
            .fill(
                LinearGradient(
                    colors: [Color(hex: 0x1B1238).opacity(0.94), Color(hex: 0x100A24).opacity(0.96)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .overlay(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .strokeBorder(
                        LinearGradient(
                            colors: [accent.opacity(0.55), accent.opacity(0.08)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 1
                    )
            )
            .shadow(color: accent.opacity(0.16), radius: 12, x: 0, y: 6)
    }
}
