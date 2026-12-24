//
//  SettingsView.swift
//  LIMINAL TEAM · v2.0 Pro
//
//  Mục Cài Đặt: hồ sơ game, sandbox, đặt lại, thông tin bản dựng.
//

import SwiftUI

struct SettingsView: View {

    @EnvironmentObject private var app: AppState
    @EnvironmentObject private var engine: EngineCore

    @State private var sandboxPath: String = ""

    var body: some View {
        VStack(spacing: 12) {
            targetCard
            sandboxCard
            engineCard
            resetCard
            buildCard
        }
    }

    private var targetCard: some View {
        NeonCard(title: "GAME ĐÍCH", icon: "gamecontroller.fill", accent: app.accent) {
            VStack(alignment: .leading, spacing: 7) {
                InfoRow(left: "Tên", right: TargetProfile.freeFire.name, valueColor: Neon.text)
                InfoRow(left: "Bundle ID", right: TargetProfile.freeFire.bundleID, valueColor: Neon.cyan)
                InfoRow(left: "Phiên bản", right: TargetProfile.freeFire.version, valueColor: Neon.text)
                InfoRow(left: "Image chính", right: TargetProfile.freeFire.mainImages.joined(separator: ", "),
                        valueColor: Neon.text)
            }
        }
    }

    private var sandboxCard: some View {
        NeonCard(title: "SANDBOX", icon: "lock.shield.fill", accent: Neon.cyan) {
            VStack(alignment: .leading, spacing: 9) {
                Text("Consume một đường dẫn trong container (dùng cho hosts/DNS).")
                    .font(.system(size: 11, weight: .medium, design: .rounded))
                    .foregroundColor(Neon.textDim)
                NeonField(placeholder: "/var/mobile/Containers/Data/…/Documents/hosts",
                          text: $sandboxPath)
                NeonButton(title: "CONSUME", icon: "key.fill", color: Neon.cyan) {
                    engine.consumeSandbox(path: sandboxPath)
                }
            }
        }
    }

    private var engineCard: some View {
        NeonCard(title: "TRẠNG THÁI ENGINE", icon: "cpu", accent: app.accent) {
            VStack(alignment: .leading, spacing: 7) {
                InfoRow(left: "Đã kết nối", right: engine.isAttached ? "PID \(engine.attachedPID)" : "Chưa",
                        valueColor: engine.isAttached ? Neon.ok : Neon.warn)
                InfoRow(left: "Quyền task_for_pid",
                        right: engine.isEntitled ? "CÓ" : "KHÔNG",
                        valueColor: engine.isEntitled ? Neon.ok : Neon.warn)
                InfoRow(left: "Image đã nạp", right: "\(engine.images.count)", valueColor: Neon.text)
                if engine.isAttached {
                    NeonButton(title: "ĐÓNG KẾT NỐI", icon: "xmark.circle", color: Neon.bad) {
                        engine.detach()
                    }
                }
            }
        }
    }

    private var resetCard: some View {
        NeonCard(title: "CẤU HÌNH", icon: "slider.horizontal.3", accent: Neon.bad) {
            VStack(alignment: .leading, spacing: 8) {
                Text("Đặt lại toàn bộ công tắc, thanh trượt và màu giao diện về mặc định.")
                    .font(.system(size: 11, weight: .medium, design: .rounded))
                    .foregroundColor(Neon.textDim)
                NeonButton(title: "ĐẶT LẠI MẶC ĐỊNH", icon: "arrow.counterclockwise", color: Neon.bad) {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        app.resetSettings()
                    }
                }
            }
        }
    }

    private var buildCard: some View {
        NeonCard(title: "BẢN DỰNG", icon: "hammer.fill", accent: app.accent) {
            VStack(alignment: .leading, spacing: 7) {
                InfoRow(left: "App", right: "LIMINAL TEAM", valueColor: Neon.text)
                InfoRow(left: "Version", right: "2.0.0 (Pro)", valueColor: Neon.text)
                InfoRow(left: "Kiểu build", right: "GitHub Actions · IPA không ký", valueColor: Neon.cyan)
            }
        }
    }
}
