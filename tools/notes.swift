// Writes latest.json from the app's changelog. Compiled with the app's own Changelog.swift and AppUpdate.swift.
import Foundation

@main
struct Notes {
    static func main() throws {
        let version = CommandLine.arguments[1]
        guard Changelog.releases.first?.version == version else {
            print("The newest changelog entry isn’t \(version)")
            exit(1)
        }
        let releases = Changelog.releases.prefix(20).map { AppUpdate.Release(version: $0.version, notes: $0.notes) }
        let update = AppUpdate(version: version, file: "Glasslet-\(version).sealed", releases: releases)
        try JSONEncoder().encode(update).write(to: URL(fileURLWithPath: CommandLine.arguments[2]))
    }
}
