//
//  InfoView.swift
//  LIMINAL TEAM · v2.0 Pro
//
//  Mục Thông Tin: hồ sơ app, hồ sơ game đích, ghi chú kỹ thuật.
//

import SwiftUI

struct InfoView: View {

    @EnvironmentObject private var app: AppState
    @EnvironmentObject private var engine: EngineCore

    private let profile = TargetProfile.freeFire

    var body: some View {
        VStack(spacing: 12) {
            brandCard
            targetCard
            engineCard
            noteCard
        }
    }

    private var brandCard: some View {
        NeonCard(title: "LIMINAL TEAM", icon: "crown.fill", accent: app.accent) {
            VStack(alignment: .leading, spacing: 10) {
                HStack(spacing: 12) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .fill(LinearGradient(colors: [app.accent, app.accent2],
                                                 startPoint: .topLeading,
                                                 endPoint: .bottomTrailing))
                            .frame(width: 56, height: 56)
                        CrownMark(size: 22, color: .white)
                    }
                    VStack(alignment: .leading, spacing: 3) {
                        Text("LIMINAL")
                            .font(.system(size: 22, weight: .black, design: .rounded))
                            .tracking(3)
                            .foregroundColor(Neon.text)
                        Text("PLAY SMART · BE STRONGER")
                            .font(.system(size: 9.5, weight: .bold, design: .rounded))
                            .tracking(1.4)
                            .foregroundColor(Neon.textDim)
                    }
                    Spacer()
                }

                Divider().background(Neon.stroke.opacity(0.3))

                InfoRow(left: "Phiên bản", right: "v2.0 Pro", valueColor: app.accent2)
                InfoRow(left: "Tên gói", right: "LIMINAL TEAM", valueColor: Neon.text)
                InfoRow(left: "Chế độ", right: "Vào thẳng menu", valueColor: Neon.ok)
                InfoRow(left: "Nhà phát triển", right: "LIMINAL TEAM", valueColor: Neon.text)
            }
        }
    }

    private var targetCard: some View {
        NeonCard(title: "GAME ĐÍCH", icon: "gamecontroller.fill", accent: Neon.cyan) {
            VStack(alignment: .leading, spacing: 7) {
                InfoRow(left: "Tên", right: profile.name, valueColor: Neon.text)
                InfoRow(left: "Bundle ID", right: profile.bundleID, valueColor: Neon.cyan)
                InfoRow(left: "Executable", right: profile.executable, valueColor: Neon.text)
                InfoRow(left: "Phiên bản", right: "\(profile.version) (\(profile.build))", valueColor: Neon.text)
                InfoRow(left: "iOS tối thiểu", right: profile.minimumOS, valueColor: Neon.text)
                InfoRow(left: "Unity", right: profile.unityVersion, valueColor: Neon.text)
                InfoRow(left: "Backend", right: profile.scriptingBackend, valueColor: Neon.text)
                InfoRow(left: "Metadata", right: profile.metadataPath, valueColor: Neon.warn)
            }
        }
    }

    private var engineCard: some View {
        NeonCard(title: "TẦNG ENGINE", icon: "cpu", accent: app.accent) {
            VStack(alignment: .leading, spacing: 7) {
                InfoRow(left: "Kiến trúc máy", right: engine.archName, valueColor: Neon.text)
                InfoRow(left: "task_for_pid",
                        right: ((engine.probeInfo["has_task_for_pid"] as? NSNumber)?.boolValue ?? false) ? "CÓ" : "KHÔNG",
                        valueColor: Neon.text)
                InfoRow(left: "Đã kết nối", right: engine.isAttached ? "PID \(engine.attachedPID)" : "Chưa",
                        valueColor: engine.isAttached ? Neon.ok : Neon.warn)
                InfoRow(left: "Số image", right: "\(engine.images.count)", valueColor: Neon.text)
            }
        }
    }

    private var noteCard: some View {
        NeonCard(title: "GHI CHÚ", icon: "exclamationmark.triangle.fill", accent: Neon.warn) {
            Text("Mọi công tắc trong menu lưu cục bộ trên máy (UserDefaults). Tầng engine chỉ trả về đúng những gì hệ thống trả lời — máy không cấp quyền thì báo lỗi thật, không có số liệu bịa.")
                .font(.system(size: 11, weight: .medium, design: .rounded))
                .foregroundColor(Neon.textDim)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}
