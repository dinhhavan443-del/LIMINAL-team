//
//  CustomizeView.swift
//  LIMINAL TEAM · v2.0 Pro
//
//  Mục Tùy Chỉnh: màu nhấn, vòng FOV, watermark, đặt lại cấu hình.
//

import SwiftUI

struct CustomizeView: View {

    @EnvironmentObject private var app: AppState

    var body: some View {
        VStack(spacing: 12) {
            accentCard
            displayCard
            resetCard
        }
    }

    // MARK: Màu nhấn

    private var accentCard: some View {
        NeonCard(title: "MÀU GIAO DIỆN", icon: "paintpalette.fill", accent: app.accent) {
            VStack(alignment: .leading, spacing: 10) {
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 140), spacing: 10)], spacing: 10) {
                    ForEach(AccentChoice.allCases) { choice in
                        accentButton(choice)
                    }
                }
            }
        }
    }

    private func accentButton(_ choice: AccentChoice) -> some View {
        let selected = app.settings.accentIndex == choice.rawValue
        return Button {
            withAnimation(.easeInOut(duration: 0.15)) {
                app.settings.accentIndex = choice.rawValue
            }
        } label: {
            HStack(spacing: 8) {
                Circle()
                    .fill(LinearGradient(colors: [choice.color, choice.second],
                                         startPoint: .topLeading,
                                         endPoint: .bottomTrailing))
                    .frame(width: 22, height: 22)
                    .overlay(Circle().strokeBorder(Color.white.opacity(0.5), lineWidth: 1))
                Text(choice.title)
                    .font(.system(size: 11.5, weight: .bold, design: .rounded))
                    .foregroundColor(selected ? Neon.text : Neon.textDim)
                Spacer()
                if selected {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 12))
                        .foregroundColor(choice.color)
                }
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 9)
            .background(Color.white.opacity(selected ? 0.09 : 0.04),
                        in: RoundedRectangle(cornerRadius: 11, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 11, style: .continuous)
                    .strokeBorder(selected ? choice.color.opacity(0.7) : Color.white.opacity(0.07),
                                  lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }

    // MARK: Hiển thị

    private var displayCard: some View {
        NeonCard(title: "HIỂN THỊ", icon: "eye.fill", accent: app.accent) {
            VStack(alignment: .leading, spacing: 3) {
                NeonToggle(title: "Vòng FOV trên màn hình",
                           isOn: $app.settings.showFOVCircle,
                           accent: app.accent,
                           icon: "circle.dashed")
                NeonToggle(title: "Watermark LIMINAL",
                           isOn: $app.settings.showWatermark,
                           accent: app.accent,
                           icon: "crown.fill")
            }
        }
    }

    // MARK: Đặt lại

    private var resetCard: some View {
        NeonCard(title: "ĐẶT LẠI", icon: "arrow.counterclockwise", accent: Neon.bad) {
            VStack(alignment: .leading, spacing: 8) {
                Text("Trả toàn bộ công tắc và thanh trượt về mặc định của bản v2.0 Pro.")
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
}
