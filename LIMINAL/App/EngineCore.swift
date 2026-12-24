//
//  EngineCore.swift
//  LIMINAL TEAM · v2.0 Pro
//
//  Cầu nối Swift ↔ tầng engine ObjC++ (LiminalEngine.h).
//  Mọi số liệu lấy thẳng từ lời gọi hệ thống — không bịa.
//

import Foundation
import Combine
import SwiftUI

// MARK: - Kiểu dữ liệu

struct EngineImage: Identifiable {
    let id = UUID()
    let name: String
    let path: String
    let base: UInt64
    let slide: UInt64
    let size: UInt64
}

enum LogLevel {
    case info, ok, warn, bad

    var color: Color {
        switch self {
        case .info: return Neon.textDim
        case .ok: return Neon.ok
        case .warn: return Neon.warn
        case .bad: return Neon.bad
        }
    }
}

struct EngineLog: Identifiable {
    let id = UUID()
    let at: Date
    let tag: String
    let text: String
    let level: LogLevel
}

// MARK: - EngineCore

final class EngineCore: ObservableObject {

    static let shared = EngineCore()

    @Published private(set) var probeInfo: [String: Any] = [:]
    @Published private(set) var attachedPID: Int32 = 0
    @Published private(set) var attachError: String = ""
    @Published private(set) var images: [EngineImage] = []
    @Published private(set) var logs: [EngineLog] = []

    @Published var pidText: String = ""
    @Published var imageFilter: String = ""
    @Published var symbolImage: String = "UnityFramework"
    @Published var symbolName: String = ""
    @Published private(set) var symbolAnswer: String = ""
    @Published private(set) var symbolOK: Bool = false
    @Published var readAddress: String = ""
    @Published var readLength: String = "64"
    @Published private(set) var readHex: String = ""

    private init() {
        refreshProbe()
        log("CORE", "LIMINAL TEAM khởi động · engine sẵn sàng", .info)
    }

    // MARK: Log

    func log(_ tag: String, _ text: String, _ level: LogLevel = .info) {
        DispatchQueue.main.async {
            self.logs.insert(EngineLog(at: Date(), tag: tag, text: text, level: level), at: 0)
            if self.logs.count > 300 {
                self.logs.removeLast(self.logs.count - 300)
            }
        }
    }

    func clearLogs() {
        logs.removeAll()
    }

    // MARK: Probe

    func refreshProbe() {
        probeInfo = FLProbe()
        let note = probeInfo["note"] as? String ?? ""
        let entitled = (probeInfo["entitled"] as? NSNumber)?.boolValue ?? false
        log("PROBE", note, entitled ? .ok : .warn)
    }

    var isEntitled: Bool {
        (probeInfo["entitled"] as? NSNumber)?.boolValue ?? false
    }

    var archName: String {
        probeInfo["arch"] as? String ?? "?"
    }

    // MARK: Attach

    var isAttached: Bool { attachedPID != 0 }

    func attach() {
        let raw = pidText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard let pid = Int32(raw), pid > 0 else {
            attachError = "PID không hợp lệ"
            log("ATTACH", "PID không hợp lệ: '\(raw)'", .bad)
            return
        }
        let res = FLAttach(NSNumber(value: pid))
        let ok = (res["ok"] as? NSNumber)?.boolValue ?? false
        if ok {
            attachedPID = pid
            attachError = ""
            log("ATTACH", "đã mở task port cho PID \(pid)", .ok)
            reloadImages()
        } else {
            let err = res["err"] as? String ?? "không rõ lỗi"
            attachError = err
            log("ATTACH", err, .bad)
        }
    }

    func detach() {
        _ = FLDetach()
        attachedPID = 0
        attachError = ""
        images = []
        log("ATTACH", "đã đóng task port", .info)
    }

    // MARK: Images

    func reloadImages() {
        let raw = FLImages()
        var rows: [EngineImage] = []
        for item in raw {
            rows.append(EngineImage(
                name: item["name"] as? String ?? "?",
                path: item["path"] as? String ?? "",
                base: (item["base"] as? NSNumber)?.uint64Value ?? 0,
                slide: (item["slide"] as? NSNumber)?.uint64Value ?? 0,
                size: (item["size"] as? NSNumber)?.uint64Value ?? 0
            ))
        }
        images = rows
        log("IMAGE", "\(rows.count) image trong \(isAttached ? "tiến trình \(attachedPID)" : "app này")",
            rows.isEmpty ? .warn : .ok)
    }

    var filteredImages: [EngineImage] {
        let q = imageFilter.trimmingCharacters(in: .whitespaces).lowercased()
        guard !q.isEmpty else { return images }
        return images.filter {
            $0.name.lowercased().contains(q) || $0.path.lowercased().contains(q)
        }
    }

    // MARK: Symbol

    func resolveSymbol() {
        let img = symbolImage.trimmingCharacters(in: .whitespacesAndNewlines)
        let sym = symbolName.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !img.isEmpty, !sym.isEmpty else {
            symbolAnswer = "Nhập tên image và tên symbol trước."
            symbolOK = false
            return
        }
        let res = FLResolveSymbol(img, sym)
        let ok = (res["ok"] as? NSNumber)?.boolValue ?? false
        symbolOK = ok
        if ok {
            let addr = (res["addr"] as? NSNumber)?.uint64Value ?? 0
            let slide = (res["slide"] as? NSNumber)?.uint64Value ?? 0
            let via = res["via"] as? String ?? ""
            symbolAnswer = String(format: "0x%llX · slide 0x%llX · qua %@", addr, slide, via)
            log("SYMBOL", "\(sym) → 0x\(String(addr, radix: 16, uppercase: true))", .ok)
        } else {
            symbolAnswer = res["err"] as? String ?? "không giải được"
            log("SYMBOL", symbolAnswer, .warn)
        }
    }

    // MARK: Đọc bộ nhớ

    func readMemory() {
        let cleaned = readAddress
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .replacingOccurrences(of: "0x", with: "")
            .replacingOccurrences(of: "0X", with: "")
        guard let addr = UInt64(cleaned, radix: 16), addr > 0 else {
            readHex = "Địa chỉ không hợp lệ (nhập hex, ví dụ 1048A2000)."
            return
        }
        let len = max(1, min(Int(readLength) ?? 64, 4096))
        guard let data = FLReadMemory(NSNumber(value: addr), NSNumber(value: len)) else {
            readHex = isAttached
                ? "Không đọc được — địa chỉ chưa map hoặc không có quyền."
                : "Chưa attach — cần task port mới đọc được."
            log("READ", readHex, .warn)
            return
        }

        let bytes = [UInt8](data)
        var lines: [String] = []
        var offset = 0
        while offset < bytes.count {
            let end = min(offset + 16, bytes.count)
            let chunk = bytes[offset..<end]
            let hex = chunk.map { String(format: "%02X", $0) }.joined(separator: " ")
            let ascii = chunk.map { b -> String in
                (b >= 32 && b < 127) ? String(UnicodeScalar(b)) : "."
            }.joined()
            let head = String(format: "%08llX", addr + UInt64(offset))
            lines.append(head + "  " + hex.padding(toLength: 47, withPad: " ", startingAt: 0) + "  " + ascii)
            offset = end
        }
        readHex = lines.joined(separator: "\n")
        log("READ", "đọc \(bytes.count) byte tại 0x\(String(addr, radix: 16, uppercase: true))", .ok)
    }

    // MARK: Ghi bộ nhớ

    @discardableResult
    func writeMemory(address: String, hex: String) -> Bool {
        let trimmed = address
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .replacingOccurrences(of: "0x", with: "")
            .replacingOccurrences(of: "0X", with: "")
        guard let addr = UInt64(trimmed, radix: 16), addr > 0 else {
            log("WRITE", "địa chỉ không hợp lệ", .bad)
            return false
        }
        let clean = hex
            .replacingOccurrences(of: " ", with: "")
            .replacingOccurrences(of: "\n", with: "")
        guard let data = EngineCore.dataFromHex(clean), !data.isEmpty else {
            log("WRITE", "dữ liệu hex không hợp lệ", .bad)
            return false
        }
        let res = FLWriteMemory(NSNumber(value: addr), data)
        let ok = (res["ok"] as? NSNumber)?.boolValue ?? false
        if ok {
            log("WRITE", "đã ghi \(data.count) byte tại 0x\(String(addr, radix: 16, uppercase: true))", .ok)
        } else {
            log("WRITE", res["err"] as? String ?? "ghi lỗi", .bad)
        }
        return ok
    }

    static func dataFromHex(_ hex: String) -> Data? {
        let chars = Array(hex)
        guard chars.count % 2 == 0 else { return nil }
        var data = Data()
        var i = 0
        while i < chars.count {
            let pair = String(chars[i...i + 1])
            guard let byte = UInt8(pair, radix: 16) else { return nil }
            data.append(byte)
            i += 2
        }
        return data
    }

    // MARK: Sandbox (DNS)

    func consumeSandbox(path: String) {
        guard !path.isEmpty else {
            log("SANDBOX", "đường dẫn trống", .warn)
            return
        }
        let res = FLSandboxConsume(path)
        let ok = (res["ok"] as? NSNumber)?.boolValue ?? false
        if ok {
            let handle = (res["handle"] as? NSNumber)?.intValue ?? 0
            log("SANDBOX", "consume OK (handle \(handle))", .ok)
        } else {
            log("SANDBOX", res["err"] as? String ?? "consume lỗi", .warn)
        }
    }
}
