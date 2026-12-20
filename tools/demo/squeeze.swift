import AVFoundation
// squeeze.swift <in> <out> <bits per second>: re-encodes the video track as H.264 at that rate, a keyframe each second.
let args = CommandLine.arguments
let input = AVURLAsset(url: URL(fileURLWithPath: args[1]))
let output = URL(fileURLWithPath: args[2])
let rate = Int(args[3])!
try? FileManager.default.removeItem(at: output)
let sem = DispatchSemaphore(value: 0)
Task {
    do {
        let track = try await input.loadTracks(withMediaType: .video)[0]
        let size = try await track.load(.naturalSize)
        let reader = try AVAssetReader(asset: input)
        let readOut = AVAssetReaderTrackOutput(track: track, outputSettings: [kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_420YpCbCr8BiPlanarVideoRange])
        reader.add(readOut)
        let writer = try AVAssetWriter(outputURL: output, fileType: .mp4)
        writer.shouldOptimizeForNetworkUse = true
        let writeIn = AVAssetWriterInput(mediaType: .video, outputSettings: [
            AVVideoCodecKey: AVVideoCodecType.h264,
            AVVideoWidthKey: size.width, AVVideoHeightKey: size.height,
            AVVideoCompressionPropertiesKey: [
                AVVideoAverageBitRateKey: rate,
                AVVideoMaxKeyFrameIntervalKey: 30,
                AVVideoProfileLevelKey: AVVideoProfileLevelH264HighAutoLevel,
                AVVideoAllowFrameReorderingKey: true,
            ],
        ])
        writeIn.expectsMediaDataInRealTime = false
        writer.add(writeIn)
        reader.startReading()
        writer.startWriting()
        writer.startSession(atSourceTime: .zero)
        let queue = DispatchQueue(label: "squeeze")
        await withCheckedContinuation { (done: CheckedContinuation<Void, Never>) in
            writeIn.requestMediaDataWhenReady(on: queue) {
                while writeIn.isReadyForMoreMediaData {
                    if let buffer = readOut.copyNextSampleBuffer() {
                        writeIn.append(buffer)
                    } else {
                        writeIn.markAsFinished()
                        done.resume()
                        return
                    }
                }
            }
        }
        await writer.finishWriting()
        if let error = writer.error { throw error }
        print(args[2].split(separator: "/").last!, (try FileManager.default.attributesOfItem(atPath: output.path)[.size] as! Int) / 1000, "KB")
    } catch {
        print("failed:", error)
    }
    sem.signal()
}
sem.wait()
