// Proves that Glasslet itself can open what is about to be published. Compiled with the app's own SealedFile.swift.
import Foundation

@main
struct Check {
    static func main() {
        let files = CommandLine.arguments.dropFirst().map { try! Data(contentsOf: URL(fileURLWithPath: $0)) }
        let code = ProcessInfo.processInfo.environment["DOWNLOAD_CODE"]!.trimmingCharacters(in: .whitespacesAndNewlines)
        guard SealedFile.open(files[0], code: code) == files[1], SealedFile.open(files[0], code: code + "x") == nil else {
            print("The sealed app can’t be opened")
            exit(1)
        }
        print("The sealed app opens with the code")
    }
}
