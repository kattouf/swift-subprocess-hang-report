# swift-subprocess hang report

This repo contains a simple `Subprocess` library example from the original library repo with minor changes like logs to help demonstrate the problem.
As you can see in the logs below, in `debug` builds everything works fine, but when we build the package in `release` configuration, the `run` call hangs for a long time (I haven't finished waiting for it to complete).

### Debug
```sh
❯ swift build -c debug && time .build/debug/swift-subprocess-hang-report
[1/1] Planning build
Building for debugging...
[3/3] Write swift-version-239F2A40393FBBF.txt
Build complete! (2.69s)
Before running ls
After running ls
64752
exited(0)
Package.resolved
Package.swift
Sources

.build/debug/swift-subprocess-hang-report  0.00s user 0.00s system 90% cpu 0.010 total
```

### Release
```sh
❯ swift build -c release && time .build/release/swift-subprocess-hang-report
[1/1] Planning build
Building for production...
[5/5] Compiling swift_subprocess_hang_report swift_subprocess_hang_report.swift
Build complete! (2.67s)
Before running ls
^C
.build/release/swift-subprocess-hang-report  0.00s user 0.00s system 0% cpu 28.262 total
```
