//
//  HomeView.swift
//  LIMINAL TEAM · v2.0 Pro
//
//  Trang Chủ: 4 bảng chính (AIMBOT · ESP · COMBAT · MOVEMENT) + thẻ thông tin bên phải.
//

import SwiftUI

struct HomeView: View {

    @EnvironmentObject private var app: AppState

    private let columns = [
        GridItem(.adaptive(minimum: 165), spacing: 12, alignment: .top)
    ]

    var body: some View {
        VStack(spacing: 12) {
            statusStrip

            LazyVGrid(columns: columns, spacing: 12) {
                aimbotCard
                espCard
                combatCard
                movementCard
            }

            ctaCard
            profileCard
        }
    }

    // MARK: Dải trạng thái nhanh

    private var statusStrip: some View {
        HStack(spacing: 8) {
            StatusPill(text: "ĐANG BẬT \(app.activeCount)/19", color: app.accent)
            StatusPill(text: "FREE FIRE \(TargetProfile.freeFire.version)", color: Neon.cyan)
            Spacer()
        }
    }

    // MARK: AIMBOT

    private var aimbotCard: some View {
        NeonCard(title: "AIMBOT", icon: "scope", accent: app.accent) {
            VStack(alignment: .leading, spacing: 10) {
                NeonSlider(title: "FOV",
                           value: $app.settings.fov,
                           range: 10...300,
                           accent: app.accent,
                           display: String(format: "%.0f°", app.settings.fov))
                NeonSlider(title: "Smooth",
                           value: $app.settings.smooth,
                           range: 0...1,
                           accent: app.accent,
                           display: String(format: "%.2f", app.settings.smooth))
                NeonToggle(title: "Aimbot", isOn: $app.settings.aimbot, accent: app.accent)
                NeonToggle(title: "Aim Scope", isOn: $app.settings.aimScope, accent: app.accent)
                NeonToggle(title: "Aim Drag", isOn: $app.settings.aimDrag, accent: app.accent)
            }
        }
    }

    // MARK: ESP

    private var espCard: some View {
        NeonCard(title: "ESP - HIỂN THỊ", icon: "eye.fill", accent: app.accent) {
            VStack(alignment: .leading, spacing: 6) {
                HStack(alignment: .top, spacing: 10) {
                    VStack(alignment: .leading, spacing: 3) {
                        NeonToggle(title: "ESP Box", isOn: $app.settings.espBox, accent: app.accent)
                        NeonToggle(title: "ESP Line", isOn: $app.settings.espLine, accent: app.accent)
                        NeonToggle(title: "ESP Name", isOn: $app.settings.espName, accent: app.accent)
                    }
                    Spacer(minLength: 0)
                    ESPMiniTarget(accent: app.accent, distance: Int(app.settings.maxDistance))
                }
                NeonToggle(title: "ESP HP", isOn: $app.settings.espHP, accent: app.accent)
                NeonToggle(title: "ESP Skeleton", isOn: $app.settings.espSkeleton, accent: app.accent)
                NeonToggle(title: "ESP Distance", isOn: $app.settings.espDistance, accent: app.accent)
            }
        }
    }

    // MARK: COMBAT

    private var combatCard: some View {
        NeonCard(title: "COMBAT", icon: "flame.fill", accent: app.accent) {
            VStack(alignment: .leading, spacing: 3) {
                NeonToggle(title: "No Recoil", isOn: $app.settings.noRecoil, accent: app.accent)
                NeonToggle(title: "No Spread", isOn: $app.settings.noSpread, accent: app.accent)
                NeonToggle(title: "Fast Reload", isOn: $app.settings.fastReload, accent: app.accent)
                NeonToggle(title: "Rapid Fire", isOn: $app.settings.rapidFire, accent: app.accent)
                NeonToggle(title: "One Shot", isOn: $app.settings.oneShot, accent: app.accent)
            }
        }
    }

    // MARK: MOVEMENT

    private var movementCard: some View {
        NeonCard(title: "MOVEMENT", icon: "figure.walk", accent: app.accent) {
            VStack(alignment: .leading, spacing: 3) {
                NeonToggle(title: "Speed x2", isOn: $app.settings.speedX2, accent: app.accent)
                NeonToggle(title: "Ghost Mode", isOn: $app.settings.ghostMode, accent: app.accent)
                NeonToggle(title: "No Clip", isOn: $app.settings.noClip, accent: app.accent)
                NeonToggle(title: "High Jump", isOn: $app.settings.highJump, accent: app.accent)
                NeonToggle(title: "Auto Run", isOn: $app.settings.autoRun, accent: app.accent)
            }
        }
    }

    // MARK: CTA

    private var ctaCard: some View {
        NeonCard(title: "ĐIỀU KHIỂN NHANH", icon: "bolt.fill", accent: Neon.cyan) {
            HStack(spacing: 10) {
                NeonButton(title: "CHỨC NĂNG", icon: "bolt.fill", color: app.accent, filled: true) {
                    app.section = .functions
                }
                NeonButton(title: "ESP", icon: "eye.fill", color: Neon.cyan, filled: false) {
                    app.section = .esp
                }
                NeonButton(title: "TÙY CHỈNH", icon: "slider.horizontal.3", color: Neon.pink, filled: false) {
                    app.section = .customize
                }
            }
        }
    }

    // MARK: Thẻ hồ sơ bên phải

    private var profileCard: some View {
        NeonCard(title: "HỒ SƠ", icon: "person.crop.circle.fill", accent: app.accent) {
            VStack(alignment: .leading, spacing: 12) {
                HStack(spacing: 10) {
                    ZStack {
                        Circle()
                            .fill(LinearGradient(colors: [app.accent, app.accent2],
                                                 startPoint: .topLeading,
                                                 endPoint: .bottomTrailing))
                            .frame(width: 44, height: 44)
                        CrownMark(size: 18, color: .white)
                    }
                    VStack(alignment: .leading, spacing: 2) {
                        HStack(spacing: 4) {
                            Text("LIMINAL")
                                .font(.system(size: 15, weight: .black, design: .rounded))
                                .tracking(1.6)
                                .foregroundColor(Neon.text)
                            Image(systemName: "checkmark.seal.fill")
                                .font(.system(size: 12))
                                .foregroundColor(Neon.cyan)
                        }
                        Text("Code · AI · Gaming")
                            .font(.system(size: 10.5, weight: .semibold, design: .rounded))
                            .foregroundColor(Neon.textDim)
                    }
                    Spacer()
                }

                VStack(alignment: .leading, spacing: 5) {
                    HStack {
                        Image(systemName: "crown.fill")
                            .font(.system(size: 10))
                            .foregroundColor(Color(hex: 0xF5C451))
                        Text("Lv.99")
                            .font(.system(size: 11.5, weight: .heavy, design: .rounded))
                            .foregroundColor(Neon.text)
                        Spacer()
                        Text("MAX")
                            .font(.system(size: 9.5, weight: .bold, design: .monospaced))
                            .foregroundColor(Neon.textDim)
                    }
                    ProgressView(value: 1.0)
                        .tint(app.accent)
                }

                Divider().background(Neon.stroke.opacity(0.3))

                Text("THÔNG TIN MENU")
                    .font(.system(size: 10, weight: .heavy, design: .rounded))
                    .tracking(1.2)
                    .foregroundColor(Neon.textDim)

                VStack(alignment: .leading, spacing: 6) {
                    InfoRow(left: "Phiên bản", right: "v2.0 Pro", valueColor: app.accent2)
                    InfoRow(left: "Trạng thái", right: "Đang hoạt động", valueColor: Neon.ok)
                    InfoRow(left: "An toàn", right: "100%", valueColor: Neon.ok)
                    InfoRow(left: "Game đích", right: "\(TargetProfile.freeFire.name) \(TargetProfile.freeFire.version)",
                            valueColor: Neon.cyan)
                }
            }
        }
    }
}

// MARK: - Hình nhân ESP thu nhỏ

struct ESPMiniTarget: View {
    var accent: Color
    var distance: Int

    var body: some View {
        VStack(spacing: 2) {
            ZStack {
                // Khung box
                RoundedRectangle(cornerRadius: 3, style: .continuous)
                    .strokeBorder(accent, lineWidth: 1.2)
                    .frame(width: 30, height: 46)
                // Xương người
                Image(systemName: "person.fill")
                    .font(.system(size: 22, weight: .bold))
                    .foregroundColor(accent.opacity(0.9))
                // Thanh máu bên trái
                HStack {
                    Rectangle()
                        .fill(Neon.bad.opacity(0.85))
                        .frame(width: 2, height: 34)
                    Spacer()
                }
                .frame(width: 36)
            }
            Text("\(distance)m")
                .font(.system(size: 8, weight: .heavy, design: .monospaced))
                .foregroundColor(accent)
        }
    }
}
