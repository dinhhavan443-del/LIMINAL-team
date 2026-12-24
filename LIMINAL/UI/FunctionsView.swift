//
//  FunctionsView.swift
//  LIMINAL TEAM · v2.0 Pro
//
//  Mục Chức Năng: các thao tác engine (probe, attach, image, symbol, đọc bộ nhớ, log).
//

import SwiftUI

struct FunctionsView: View {

    @EnvironmentObject private var app: AppState
    @EnvironmentObject private var engine: EngineCore

    var body: some View {
        VStack(spacing: 12) {
            capabilityCard
            attachCard
            imagesCard
            symbolCard
            readCard
            logCard
        }
    }

    // MARK: Máy này có gì

    private var capabilityCard: some View {
        NeonCard(title: "MÁY NÀY CÓ GÌ", icon: "cpu", accent: app.accent) {
            VStack(alignment: .leading, spacing: 8) {
                InfoRow(left: "Kiến trúc", right: engine.archName, valueColor: Neon.cyan)
                InfoRow(left: "task_for_pid",
                        right: boolText("has_task_for_pid"),
                        valueColor: boolColor("has_task_for_pid"))
                InfoRow(left: "sandbox_extension_consume",
                        right: boolText("has_sandbox"),
                        valueColor: boolColor("has_sandbox"))
                InfoRow(left: "fileport_makeport",
                        right: boolText("has_fileport"),
                        valueColor: boolColor("has_fileport"))
                InfoRow(left: "Quyền hiện tại",
                        right: boolText("entitled"),
                        valueColor: boolColor("entitled"))

                if let note = engine.probeInfo["note"] as? String {
                    Text(note)
                        .font(.system(size: 11, weight: .medium, design: .rounded))
                        .foregroundColor(Neon.textDim)
                        .fixedSize(horizontal: false, vertical: true)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }

                NeonButton(title: "DÒ LẠI", icon: "arrow.clockwise", color: Neon.cyan) {
                    engine.refreshProbe()
                }
            }
        }
    }

    private func boolText(_ key: String) -> String {
        let v = (engine.probeInfo[key] as? NSNumber)?.boolValue ?? false
        return v ? "CÓ" : "KHÔNG"
    }

    private func boolColor(_ key: String) -> Color {
        let v = (engine.probeInfo[key] as? NSNumber)?.boolValue ?? false
        return v ? Neon.ok : Neon.warn
    }

    // MARK: Kết nối tiến trình

    private var attachCard: some View {
        NeonCard(title: "KẾT NỐI TIẾN TRÌNH", icon: "link", accent: app.accent,
                 trailing: engine.isAttached ? "PID \(engine.attachedPID)" : "CHƯA KẾT NỐI") {
            VStack(alignment: .leading, spacing: 10) {
                HStack(spacing: 8) {
                    NeonField(placeholder: "PID tiến trình (vd 1234)", text: $engine.pidText)
                    NeonButton(title: "ATTACH", icon: "bolt.fill", color: Neon.ok, filled: true) {
                        engine.attach()
                    }
                    .frame(width: 110)
                }

                if !engine.attachError.isEmpty {
                    Text(engine.attachError)
                        .font(.system(size: 11, weight: .semibold, design: .rounded))
                        .foregroundColor(Neon.bad)
                }

                if engine.isAttached {
                    NeonButton(title: "ĐÓNG KẾT NỐI", icon: "xmark.circle", color: Neon.bad) {
                        engine.detach()
                    }
                }
            }
        }
    }

    // MARK: Image

    private var imagesCard: some View {
        NeonCard(title: "IMAGE ĐANG NẠP", icon: "square.stack.3d.up.fill", accent: app.accent,
                 trailing: "\(engine.filteredImages.count)") {
            VStack(alignment: .leading, spacing: 10) {
                HStack(spacing: 8) {
                    NeonField(placeholder: "Lọc theo tên image…", text: $engine.imageFilter, mono: false)
                    NeonButton(title: "NẠP LẠI", icon: "arrow.clockwise", color: Neon.cyan) {
                        engine.reloadImages()
                    }
                    .frame(width: 100)
                }

                if engine.images.isEmpty {
                    Text("Chưa có image — bấm NẠP LẠI để đọc danh sách.")
                        .font(.system(size: 11, weight: .medium, design: .rounded))
                        .foregroundColor(Neon.textDim)
                } else {
                    VStack(alignment: .leading, spacing: 6) {
                        ForEach(engine.filteredImages.prefix(10)) { img in
                            HStack(spacing: 6) {
                                Text(img.name)
                                    .font(.system(size: 11, weight: .bold, design: .monospaced))
                                    .foregroundColor(Neon.text)
                                    .lineLimit(1)
                                Spacer(minLength: 4)
                                Text(String(format: "0x%llX", img.base))
                                    .font(.system(size: 10, weight: .medium, design: .monospaced))
                                    .foregroundColor(app.accent2)
                            }
                        }
                        if engine.filteredImages.count > 10 {
                            Text("… và \(engine.filteredImages.count - 10) image nữa")
                                .font(.system(size: 10.5, weight: .medium, design: .rounded))
                                .foregroundColor(Neon.textDim)
                        }
                    }
                }
            }
        }
    }

    // MARK: Symbol

    private var symbolCard: some View {
        NeonCard(title: "GIẢI SYMBOL", icon: "number", accent: app.accent) {
            VStack(alignment: .leading, spacing: 10) {
                HStack(spacing: 8) {
                    NeonField(placeholder: "image (vd UnityFramework)", text: $engine.symbolImage)
                    NeonField(placeholder: "symbol", text: $engine.symbolName)
                }
                NeonButton(title: "GIẢI", icon: "magnifyingglass", color: Neon.cyan) {
                    engine.resolveSymbol()
                }
                if !engine.symbolAnswer.isEmpty {
                    Text(engine.symbolAnswer)
                        .font(.system(size: 11, weight: .medium, design: .monospaced))
                        .foregroundColor(engine.symbolOK ? Neon.ok : Neon.warn)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }
    }

    // MARK: Đọc bộ nhớ

    private var readCard: some View {
        NeonCard(title: "ĐỌC BỘ NHỚ", icon: "memorychip", accent: app.accent) {
            VStack(alignment: .leading, spacing: 10) {
                HStack(spacing: 8) {
                    NeonField(placeholder: "Địa chỉ hex (vd 1048A2000)", text: $engine.readAddress)
                    NeonField(placeholder: "Độ dài", text: $engine.readLength)
                        .frame(width: 70)
                    NeonButton(title: "ĐỌC", icon: "arrow.down.doc", color: Neon.violet) {
                        engine.readMemory()
                    }
                    .frame(width: 80)
                }

                if !engine.readHex.isEmpty {
                    ScrollView(.horizontal, showsIndicators: false) {
                        Text(engine.readHex)
                            .font(.system(size: 10, weight: .medium, design: .monospaced))
                            .foregroundColor(Neon.text)
                            .textSelection(.enabled)
                    }
                    .padding(10)
                    .background(Color.black.opacity(0.35),
                                in: RoundedRectangle(cornerRadius: 10, style: .continuous))
                }
            }
        }
    }

    // MARK: Nhật ký

    private var logCard: some View {
        NeonCard(title: "NHẬT KÝ", icon: "list.bullet.rectangle", accent: app.accent,
                 trailing: "\(engine.logs.count)") {
            VStack(alignment: .leading, spacing: 8) {
                if engine.logs.isEmpty {
                    Text("Chưa có dòng nào.")
                        .font(.system(size: 11, weight: .medium, design: .rounded))
                        .foregroundColor(Neon.textDim)
                } else {
                    ForEach(engine.logs.prefix(25)) { item in
                        HStack(alignment: .top, spacing: 6) {
                            Text(item.tag)
                                .font(.system(size: 9.5, weight: .heavy, design: .monospaced))
                                .foregroundColor(item.level.color)
                                .frame(width: 58, alignment: .leading)
                            Text(item.text)
                                .font(.system(size: 10.5, weight: .medium, design: .monospaced))
                                .foregroundColor(Neon.textDim)
                                .fixedSize(horizontal: false, vertical: true)
                            Spacer(minLength: 0)
                        }
                    }
                }

                NeonButton(title: "XOÁ NHẬT KÝ", icon: "trash", color: Neon.bad) {
                    engine.clearLogs()
                }
            }
        }
    }
}
