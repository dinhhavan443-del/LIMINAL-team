//
//  Components.swift
//  LIMINAL TEAM · v2.0 Pro
//
//  Các thành phần dùng chung: thẻ neon, công tắc, thanh trượt, nhãn trạng thái.
//

import SwiftUI

// MARK: - Logo / vương miện

struct CrownMark: View {
    var size: CGFloat = 16
    var color: Color = Neon.violet

    var body: some View {
        Image(systemName: "crown.fill")
            .font(.system(size: size, weight: .bold))
            .foregroundColor(color)
            .shadow(color: color.opacity(0.6), radius: 6)
    }
}

// MARK: - Thẻ panel

struct NeonCard<Content: View>: View {
    let title: String
    var icon: String = "sparkles"
    var accent: Color = Neon.purple
    var trailing: String? = nil
    let content: () -> Content

    init(title: String,
         icon: String = "sparkles",
         accent: Color = Neon.purple,
         trailing: String? = nil,
         @ViewBuilder content: @escaping () -> Content) {
        self.title = title
        self.icon = icon
        self.accent = accent
        self.trailing = trailing
        self.content = content
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 7) {
                Image(systemName: icon)
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(accent)
                Text(title)
                    .font(.system(size: 12, weight: .heavy, design: .rounded))
                    .tracking(1.1)
                    .foregroundColor(Neon.text)
                Spacer()
                if let trailing = trailing {
                    Text(trailing)
                        .font(.system(size: 10, weight: .bold, design: .monospaced))
                        .foregroundColor(accent)
                }
            }
            .padding(.bottom, 2)

            content()
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(PanelBackground(accent: accent))
    }
}

// MARK: - Nhãn trạng thái

struct StatusPill: View {
    let text: String
    var color: Color = Neon.ok
    var dot: Bool = true

    var body: some View {
        HStack(spacing: 5) {
            if dot {
                Circle()
                    .fill(color)
                    .frame(width: 6, height: 6)
                    .shadow(color: color.opacity(0.9), radius: 4)
            }
            Text(text)
                .font(.system(size: 9.5, weight: .heavy, design: .rounded))
                .tracking(0.8)
                .foregroundColor(color)
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .background(color.opacity(0.12), in: Capsule())
        .overlay(Capsule().strokeBorder(color.opacity(0.35), lineWidth: 1))
    }
}

// MARK: - Công tắc neon

struct NeonToggle: View {
    let title: String
    @Binding var isOn: Bool
    var accent: Color = Neon.purple
    var icon: String? = nil

    var body: some View {
        Button {
            withAnimation(.easeInOut(duration: 0.16)) {
                isOn.toggle()
            }
        } label: {
            HStack(spacing: 8) {
                if let icon = icon {
                    Image(systemName: icon)
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundColor(isOn ? accent : Neon.textDim)
                        .frame(width: 16)
                }
                Text(title)
                    .font(.system(size: 12.5, weight: .semibold, design: .rounded))
                    .foregroundColor(isOn ? Neon.text : Neon.textDim)
                Spacer(minLength: 6)
                ZStack(alignment: isOn ? .trailing : .leading) {
                    Capsule()
                        .fill(
                            isOn
                                ? AnyShapeStyle(LinearGradient(colors: [accent, accent.opacity(0.65)],
                                                               startPoint: .leading,
                                                               endPoint: .trailing))
                                : AnyShapeStyle(Color.white.opacity(0.08))
                        )
                        .frame(width: 42, height: 24)
                        .overlay(
                            Capsule().strokeBorder(isOn ? accent.opacity(0.7) : Color.white.opacity(0.10),
                                                   lineWidth: 1)
                        )
                    Circle()
                        .fill(Color.white)
                        .frame(width: 17, height: 17)
                        .padding(3.5)
                        .shadow(color: isOn ? accent.opacity(0.8) : .clear, radius: 5)
                }
            }
            .contentShape(Rectangle())
            .padding(.vertical, 3)
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Thanh trượt neon

struct NeonSlider: View {
    let title: String
    @Binding var value: Double
    let range: ClosedRange<Double>
    var accent: Color = Neon.violet
    var display: String

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(title)
                    .font(.system(size: 12, weight: .semibold, design: .rounded))
                    .foregroundColor(Neon.textDim)
                Spacer()
                Text(display)
                    .font(.system(size: 11.5, weight: .heavy, design: .monospaced))
                    .foregroundColor(accent)
            }
            Slider(value: $value, in: range)
                .tint(accent)
        }
    }
}

// MARK: - Hàng thông tin

struct InfoRow: View {
    let left: String
    let right: String
    var valueColor: Color = Neon.text

    var body: some View {
        HStack(spacing: 8) {
            Text(left)
                .font(.system(size: 11.5, weight: .medium, design: .rounded))
                .foregroundColor(Neon.textDim)
            Spacer(minLength: 8)
            Text(right)
                .font(.system(size: 11.5, weight: .bold, design: .monospaced))
                .foregroundColor(valueColor)
                .lineLimit(1)
                .truncationMode(.middle)
        }
    }
}

// MARK: - Nút

struct NeonButton: View {
    let title: String
    var icon: String? = nil
    var color: Color = Neon.cyan
    var filled: Bool = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                if let icon = icon {
                    Image(systemName: icon)
                        .font(.system(size: 11, weight: .bold))
                }
                Text(title)
                    .font(.system(size: 11.5, weight: .heavy, design: .rounded))
                    .tracking(0.8)
            }
            .foregroundColor(filled ? Color(hex: 0x0A0618) : color)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 10)
            .background(
                Group {
                    if filled {
                        LinearGradient(colors: [color, color.opacity(0.75)],
                                       startPoint: .leading, endPoint: .trailing)
                    } else {
                        color.opacity(0.12)
                    }
                },
                in: RoundedRectangle(cornerRadius: 11, style: .continuous)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 11, style: .continuous)
                    .strokeBorder(color.opacity(filled ? 0.9 : 0.4), lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Ô nhập

struct NeonField: View {
    let placeholder: String
    @Binding var text: String
    var mono: Bool = true

    var body: some View {
        TextField(placeholder, text: $text)
            .textInputAutocapitalization(.never)
            .autocorrectionDisabled()
            .font(.system(size: 12, weight: .medium, design: mono ? .monospaced : .rounded))
            .foregroundColor(Neon.text)
            .padding(.horizontal, 10)
            .padding(.vertical, 9)
            .background(Color.white.opacity(0.05),
                        in: RoundedRectangle(cornerRadius: 10, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .strokeBorder(Neon.purple.opacity(0.25), lineWidth: 1)
            )
    }
}
