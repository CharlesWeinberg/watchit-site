import AVFoundation
import AppKit
// make.swift <out dir> <golf> <golf seconds> <skate>: the demo's recording (video only, 960x540 H.264), a strip of
// frames every half second for the filmstrip, and a still of the skate trick for when nothing moves.
let args = CommandLine.arguments
let out = URL(fileURLWithPath: args[1])
let golf = AVURLAsset(url: URL(fileURLWithPath: args[2]))
let golfSeconds = Double(args[3])!
let skate = AVURLAsset(url: URL(fileURLWithPath: args[4]))
let sem = DispatchSemaphore(value: 0)
Task {
    do {
        let composition = AVMutableComposition()
        let track = composition.addMutableTrack(withMediaType: .video, preferredTrackID: kCMPersistentTrackID_Invalid)!
        let g = try await golf.loadTracks(withMediaType: .video)[0]
        let s = try await skate.loadTracks(withMediaType: .video)[0]
        let skateDuration = try await skate.load(.duration)
        try track.insertTimeRange(CMTimeRange(start: .zero, duration: CMTime(seconds: golfSeconds, preferredTimescale: 600)), of: g, at: .zero)
        try track.insertTimeRange(CMTimeRange(start: .zero, duration: skateDuration), of: s, at: composition.duration)
        let movie = out.appendingPathComponent("session.mp4")
        try? FileManager.default.removeItem(at: movie)
        let export = AVAssetExportSession(asset: composition, presetName: AVAssetExportPreset960x540)!
        export.outputURL = movie
        export.outputFileType = .mp4
        export.shouldOptimizeForNetworkUse = true
        await export.export()
        if let error = export.error { throw error }
        let made = AVURLAsset(url: movie)
        let duration = try await made.load(.duration).seconds
        print(String(format: "session.mp4 %.3f s, %d KB", duration, (try FileManager.default.attributesOfItem(atPath: movie.path)[.size] as! Int) / 1000))

        let gen = AVAssetImageGenerator(asset: made)
        gen.requestedTimeToleranceBefore = .zero
        gen.requestedTimeToleranceAfter = .zero
        gen.maximumSize = CGSize(width: 320, height: 180)
        var frames: [CGImage] = []
        var t = 0.0
        while t < duration - 0.01 {
            frames.append(try await gen.image(at: CMTime(seconds: t, preferredTimescale: 600)).image)
            t += 0.5
        }
        let sheet = NSImage(size: NSSize(width: 320 * frames.count, height: 180))
        sheet.lockFocus()
        for (i, frame) in frames.enumerated() {
            NSImage(cgImage: frame, size: NSSize(width: 320, height: 180)).draw(in: NSRect(x: 320 * i, y: 0, width: 320, height: 180))
        }
        sheet.unlockFocus()
        let rep = NSBitmapImageRep(data: sheet.tiffRepresentation!)!
        try rep.representation(using: .jpeg, properties: [.compressionFactor: 0.62])!.write(to: out.appendingPathComponent("frames.jpg"))
        print("frames.jpg", frames.count, "frames")

        gen.maximumSize = CGSize(width: 960, height: 540)
        let still = try await gen.image(at: CMTime(seconds: golfSeconds + 2.0, preferredTimescale: 600)).image
        try NSBitmapImageRep(cgImage: still).representation(using: .jpeg, properties: [.compressionFactor: 0.7])!.write(to: out.appendingPathComponent("still.jpg"))
    } catch {
        print("failed:", error)
    }
    sem.signal()
}
sem.wait()
