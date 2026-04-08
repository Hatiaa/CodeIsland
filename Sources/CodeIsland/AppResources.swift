import Foundation

enum AppResources {
    private static let bundleName = "CodeIsland_CodeIsland.bundle"

    static let bundle: Bundle = {
        for url in candidateBundleURLs() {
            if let bundle = Bundle(url: url) {
                return bundle
            }
        }
        fatalError("could not load resource bundle \(bundleName)")
    }()

    static func url(forResource name: String, withExtension ext: String?, subdirectory: String? = nil) -> URL? {
        bundle.url(forResource: name, withExtension: ext, subdirectory: subdirectory)
    }

    private static func candidateBundleURLs() -> [URL] {
        var urls: [URL] = []

        if let resourceURL = Bundle.main.resourceURL {
            urls.append(resourceURL.appendingPathComponent(bundleName))
        }

        let bundleURL = Bundle.main.bundleURL
        urls.append(bundleURL.appendingPathComponent(bundleName))
        urls.append(bundleURL.deletingLastPathComponent().appendingPathComponent(bundleName))

        let cwd = URL(fileURLWithPath: FileManager.default.currentDirectoryPath, isDirectory: true)
        let buildDirs = [
            ".build/debug",
            ".build/release",
            ".build/arm64-apple-macosx/debug",
            ".build/arm64-apple-macosx/release",
            ".build/x86_64-apple-macosx/debug",
            ".build/x86_64-apple-macosx/release",
        ]
        for dir in buildDirs {
            urls.append(cwd.appendingPathComponent(dir).appendingPathComponent(bundleName))
        }

        return urls
    }
}
