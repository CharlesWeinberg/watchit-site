import AVFoundation
import AppKit
// sprite.swift <movie> <out.jpg> <step> <width> <height> <quality>: one row of frames, `step` seconds apart.
let a = CommandLine.arguments
let asset = AVURLAsset(url: URL(fileURLWithPath: a[1]))
let step = Double(a[3])!, w = Double(a[4])!, h = Double(a[5])!, q = Double(a[6])!
let sem = DispatchSemaphore(value: 0)
Task {
    let gen = AVAssetImageGenerator(asset: asset)
    gen.requestedTimeToleranceBefore = .zero
    gen.requestedTimeToleranceAfter = .zero
    gen.maximumSize = CGSize(width: w, height: h)
    let duration = try await asset.load(.duration).seconds
    var frames: [CGImage] = []
    var t = 0.0
    while t < duration - 0.01 {
        frames.append(try await gen.image(at: CMTime(seconds: t, preferredTimescale: 600)).image)
        t += step
    }
    let context = CGContext(data: nil, width: Int(w) * frames.count, height: Int(h), bitsPerComponent: 8, bytesPerRow: 0,
                            space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue)!
    for (i, f) in frames.enumerated() {
        context.draw(f, in: CGRect(x: w * Double(i), y: 0, width: w, height: h))
    }
    let rep = NSBitmapImageRep(cgImage: context.makeImage()!)
    try rep.representation(using: .jpeg, properties: [.compressionFactor: q])!.write(to: URL(fileURLWithPath: a[2]))
    print(frames.count, "frames,", (try FileManager.default.attributesOfItem(atPath: a[2])[.size] as! Int) / 1000, "KB")
    sem.signal()
}
sem.wait()
