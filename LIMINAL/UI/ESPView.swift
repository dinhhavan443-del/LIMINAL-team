//
//  ESPView.swift
//  LIMINAL TEAM · v2.0 Pro
//
//  Mục ESP: bật/tắt từng lớp hiển thị + khung xem trước bố cục.
//

import SwiftUI

struct ESPView: View {

    @EnvironmentObject private var app: AppState

    var body: some View {
        VStack(spacing: 12) {
            previewCard
            togglesCard
            rangeCard
        }
    }

    // MARK: Khung xem trước

    private var previewCard: some View {
        NeonCard(title: "XEM TRƯỚC ESP", icon: "eye.fill", accent: app.accent,
                 trailing: app.settings.espDistance ? "DISTANCE ON" : "DISTANCE OFF") {
            ZStack {
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(Color(hex: 0x0A0716))
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .strokeBorder(app.accent.opacity(0.25), lineWidth: 1)

                GeometryReader { geo in
                    ZStack {
                        // Tâm ngắm
                        Circle()
                            .strokeBorder(app.accent.opacity(0.55), lineWidth: 1)
                            .frame(width: 46, height: 46)
                            .position(x: geo.size.width / 2, y: geo.size.height / 2)

                        target(at: CGPoint(x: geo.size.width * 0.30, y: geo.size.height * 0.46),
                               name: "Player_01", hp: 0.82, dist: Int(app.settings.maxDistance * 0.4))
                        target(at: CGPoint(x: geo.size.width * 0.70, y: geo.size.height * 0.55),
                               name: "Player_02", hp: 0.45, dist: Int(app.settings.maxDistance * 0.7))
                        target(at: CGPoint(x: geo.size.width * 0.52, y: geo.size.height * 0.79),
                               name: "Player_03", hp: 0.22, dist: Int(app.settings.maxDistance * 0.92))
                    }
                }
                .frame(height: 210)
            }
        }
    }

    private func target(at point: CGPoint, name: String, hp: Double, dist: Int) -> some View {
        let s = app.settings
        return ZStack {
            // Box
            if s.espBox {
                Rectangle()
                    .strokeBorder(app.accent2, lineWidth: 1.2)
                    .frame(width: 34, height: 62)
            }
            // Xương
            if s.espSkeleton {
                Image(systemName: "person.fill")
                    .font(.system(size: 30, weight: .bold))
                    .foregroundColor(Neon.pink.opacity(0.85))
            }
            // Tên
            if s.espName {
                Text(name)
                    .font(.system(size: 8, weight: .heavy, design: .monospaced))
                    .foregroundColor(Neon.text)
                    .offset(y: -38)
            }
            // Máu
            if s.espHP {
                HStack(spacing: 0) {
                    ZStack(alignment: .bottom) {
                        Rectangle()
                            .fill(Color.white.opacity(0.10))
                            .frame(width: 3, height: 62)
                        Rectangle()
                            .fill(hp > 0.6 ? Neon.ok : (hp > 0.3 ? Neon.warn : Neon.bad))
                            .frame(width: 3, height: 62 * CGFloat(hp))
                    }
                    Spacer()
                }
                .frame(width: 44)
            }
            // Khoảng cách
            if s.espDistance {
                Text("\(dist)m")
                    .font(.system(size: 8, weight: .heavy, design: .monospaced))
                    .foregroundColor(Neon.cyan)
                    .offset(y: 38)
            }
        }
        .position(point)
    }

    // MARK: Công tắc

    private var togglesCard: some View {
        NeonCard(title: "LỚP HIỂN THỊ", icon: "square.stack.3d.up.fill", accent: app.accent) {
            VStack(alignment: .leading, spacing: 3) {
                NeonToggle(title: "ESP Box", isOn: $app.settings.espBox, accent: app.accent, icon: "rectangle")
                NeonToggle(title: "ESP Line", isOn: $app.settings.espLine, accent: app.accent, icon: "line.diagonal")
                NeonToggle(title: "ESP Name", isOn: $app.settings.espName, accent: app.accent, icon: "character.textbox")
                NeonToggle(title: "ESP HP", isOn: $app.settings.espHP, accent: app.accent, icon: "heart.fill")
                NeonToggle(title: "ESP Skeleton", isOn: $app.settings.espSkeleton, accent: app.accent, icon: "person.fill")
                NeonToggle(title: "ESP Distance", isOn: $app.settings.espDistance, accent: app.accent, icon: "ruler")
            }
        }
    }

    // MARK: Khoảng cách

    private var rangeCard: some View {
        NeonCard(title: "TẦM QUÉT", icon: "ruler", accent: app.accent) {
            NeonSlider(title: "Khoảng cách tối đa",
                       value: $app.settings.maxDistance,
                       range: 20...800,
                       accent: app.accent,
                       display: String(format: "%.0f m", app.settings.maxDistance))
        }
    }
}
