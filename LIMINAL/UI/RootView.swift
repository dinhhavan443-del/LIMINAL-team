//
//  RootView.swift
//  LIMINAL TEAM · v2.0 Pro
//
//  Khung chính: thanh logo trên cùng → dải mục → nội dung mục đang mở.
//  Mở app là vào thẳng đây (không có cổng khoá).
//

import SwiftUI

struct RootView: View {

    @EnvironmentObject private var app: AppState
    @EnvironmentObject private var engine: EngineCore

    var body: some View {
        ZStack {
            LiminalBackground()

            VStack(spacing: 10) {
                HeaderBar()

                TabStrip()

                ScrollView(showsIndicators: false) {
                    content
                        .padding(.horizontal, 14)
                        .padding(.top, 2)
                        .padding(.bottom, 26)
                }
            }
        }
    }

    @ViewBuilder
    private var content: some View {
        switch app.section {
        case .home:
            HomeView()
        case .functions:
            FunctionsView()
        case .esp:
            ESPView()
        case .customize:
            CustomizeView()
        case .info:
            InfoView()
        case .settings:
            SettingsView()
        }
    }
}

// MARK: - Thanh đầu

struct HeaderBar: View {

    @EnvironmentObject private var app: AppState

    var body: some View {
        HStack(spacing: 10) {
            ZStack {
                Circle()
                    .fill(Neon.violet.opacity(0.18))
                    .frame(width: 38, height: 38)
                    .overlay(Circle().strokeBorder(Neon.violet.opacity(0.55), lineWidth: 1))
                CrownMark(size: 16, color: app.accent2)
            }

            VStack(alignment: .leading, spacing: 1) {
                Text("LIMINAL")
                    .font(.system(size: 19, weight: .black, design: .rounded))
                    .tracking(3)
                    .foregroundStyle(
                        LinearGradient(colors: [Neon.text, app.accent2],
                                       startPoint: .leading,
                                       endPoint: .trailing)
                    )
                Text("PLAY SMART · BE STRONGER")
                    .font(.system(size: 8, weight: .bold, design: .rounded))
                    .tracking(1.4)
                    .foregroundColor(Neon.textDim)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 4) {
                StatusPill(text: "v2.0 PRO", color: app.accent)
                StatusPill(text: "AN TOÀN 100%", color: Neon.ok)
            }
        }
        .padding(.horizontal, 16)
        .padding(.top, 6)
    }
}

// MARK: - Dải mục

struct TabStrip: View {

    @EnvironmentObject private var app: AppState

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(AppState.Section.allCases) { item in
                    tabButton(item)
                }
            }
            .padding(.horizontal, 14)
        }
    }

    private func tabButton(_ item: AppState.Section) -> some View {
        let active = app.section == item
        return Button {
            withAnimation(.easeInOut(duration: 0.18)) {
                app.section = item
            }
        } label: {
            HStack(spacing: 6) {
                Image(systemName: item.icon)
                    .font(.system(size: 11, weight: .bold))
                Text(item.title)
                    .font(.system(size: 12, weight: .heavy, design: .rounded))
                    .tracking(0.4)
            }
            .foregroundColor(active ? Color(hex: 0x0A0618) : Neon.textDim)
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(
                Group {
                    if active {
                        LinearGradient(colors: [app.accent, app.accent2],
                                       startPoint: .leading,
                                       endPoint: .trailing)
                    } else {
                        Color.white.opacity(0.05)
                    }
                },
                in: Capsule()
            )
            .overlay(
                Capsule().strokeBorder(active ? app.accent.opacity(0.9) : Color.white.opacity(0.08),
                                       lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }
}
