import AppKit
import Foundation

private let githubPullRequestPattern = try! NSRegularExpression(
    pattern: #"(?i)(?:https?://)?(?:www\.)?github\.com/([^/\s\"'<>]+)/([^/\s\"'<>]+)/pull/(\d+)"#
)

private func strings(from pasteboard: NSPasteboard) -> [String] {
    var values: [String] = []

    for type in [
        NSPasteboard.PasteboardType.URL,
        NSPasteboard.PasteboardType.html,
        NSPasteboard.PasteboardType.string,
    ] {
        if let value = pasteboard.string(forType: type) {
            values.append(value)
        }
    }

    if let data = pasteboard.data(forType: .rtf),
       let attributedString = NSAttributedString(
           rtf: data,
           documentAttributes: nil
       ) {
        let range = NSRange(location: 0, length: attributedString.length)
        attributedString.enumerateAttribute(.link, in: range) { value, _, _ in
            if let url = value as? URL {
                values.append(url.absoluteString)
            } else if let value = value as? String {
                values.append(value)
            }
        }
        values.append(attributedString.string)
    }

    return values
}

private func linearReviewURL(from values: [String]) -> URL? {
    for value in values {
        let range = NSRange(value.startIndex..., in: value)
        guard let match = githubPullRequestPattern.firstMatch(
            in: value,
            range: range
        ) else {
            continue
        }

        let parts = (1...3).compactMap { index -> String? in
            guard let range = Range(match.range(at: index), in: value) else {
                return nil
            }
            return String(value[range])
        }

        guard parts.count == 3 else {
            continue
        }

        return URL(
            string: "https://linear.review/\(parts[0])/\(parts[1])/pull/\(parts[2])"
        )
    }

    return nil
}

final class ServiceProvider: NSObject {
    @objc func openInLinear(
        _ pasteboard: NSPasteboard,
        userData: String?,
        error: AutoreleasingUnsafeMutablePointer<NSString?>
    ) {
        guard let reviewURL = linearReviewURL(from: strings(from: pasteboard)) else {
            error.pointee = "The selected content does not contain a GitHub pull request link."
            return
        }

        guard let linearApplication = NSWorkspace.shared.urlForApplication(
            withBundleIdentifier: "com.linear"
        ) else {
            error.pointee = "The Linear desktop app is not installed."
            return
        }

        let configuration = NSWorkspace.OpenConfiguration()
        configuration.activates = true
        NSWorkspace.shared.open(
            [reviewURL],
            withApplicationAt: linearApplication,
            configuration: configuration
        ) { _, openError in
            if let openError {
                NSApp.presentError(openError)
            }
        }
    }
}

let application = NSApplication.shared
let serviceProvider = ServiceProvider()
application.setActivationPolicy(.accessory)
application.servicesProvider = serviceProvider
NSUpdateDynamicServices()
application.run()
