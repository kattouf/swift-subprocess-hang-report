import ArgumentParser
import Subprocess

@main
struct swift_subprocess_hang_report: AsyncParsableCommand {
    mutating func run() async throws {

        print("Before running ls")
        let result = try await Subprocess.run(.name("ls"), output: .string(limit: 4096))
        print("After running ls")

        print(result.processIdentifier) // prints 1234
        print(result.terminationStatus) // prints exited(0)

        print(result.standardOutput ?? "<none>") // prints LICENSE Package.swift ...
    }
}
