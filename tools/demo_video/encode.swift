// frames_test.dart が作ったコマを、動画にする
//   swift tools/demo_video/encode.swift                 (Google Play用: 1080×1920、音なし)
//   IOS=1 swift tools/demo_video/encode.swift           (App Store用: 886×1920、H.264 High 4.0、無音のAAC付き)
//   IOS=1 DEMO_LANG=en swift tools/demo_video/encode.swift (App Store用の日本語以外の版。コマは --dart-define=LANG=en で作る)
import AVFoundation
import AppKit

let ios = ProcessInfo.processInfo.environment["IOS"] != nil
let lang = ios ? ProcessInfo.processInfo.environment["DEMO_LANG"] ?? "ja" : "ja"
let W = ios ? 886 : 1080, H = 1920, fps = 30
let fade = 0.35
let dir = ios ? (lang == "ja" ? "build/demo_video/frames_ios/" : "build/demo_video/frames_ios_\(lang)/") : "build/demo_video/frames/"
let output = URL(fileURLWithPath: ios ? (lang == "ja" ? "build/demo_video/demo_ios_886x1920.mp4" : "build/demo_video/demo_ios_886x1920_\(lang).mp4") : "build/demo_video/demo_ja_moving.mp4")

let list = try! String(contentsOfFile: dir + "list.tsv", encoding: .utf8)
  .split(separator: "\n").map { $0.split(separator: "\t").map(String.init) }

func load(_ name: String) -> CGImage {
  let source = CGImageSourceCreateWithURL(URL(fileURLWithPath: dir + name) as CFURL, nil)!
  return CGImageSourceCreateImageAtIndex(source, 0, nil)!
}

try? FileManager.default.removeItem(at: output)
let writer = try! AVAssetWriter(outputURL: output, fileType: .mp4)
var compression: [String: Any] = [AVVideoAverageBitRateKey: ios ? 10_000_000 : 8_000_000]
if ios {
  // App Storeの決まり: H.264、High Profile Level 4.0まで、30fpsまで、10〜12Mbps
  compression[AVVideoProfileLevelKey] = AVVideoProfileLevelH264High40
  compression[AVVideoExpectedSourceFrameRateKey] = fps
  compression[AVVideoMaxKeyFrameIntervalKey] = fps
}
let input = AVAssetWriterInput(mediaType: .video, outputSettings: [
  AVVideoCodecKey: AVVideoCodecType.h264, AVVideoWidthKey: W, AVVideoHeightKey: H,
  AVVideoCompressionPropertiesKey: compression,
])
let adaptor = AVAssetWriterInputPixelBufferAdaptor(assetWriterInput: input, sourcePixelBufferAttributes: [
  kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32ARGB,
  kCVPixelBufferWidthKey as String: W, kCVPixelBufferHeightKey as String: H,
])
writer.add(input)

let totalSeconds = list.reduce(0.0) { $0 + Double($1[1])! }

// App Storeのアプリのプレビューは、ステレオのAAC(48kHz、256kbps)の音が付いている形にする。中身は無音
var pcm = AudioStreamBasicDescription(
  mSampleRate: 48000, mFormatID: kAudioFormatLinearPCM,
  mFormatFlags: kAudioFormatFlagIsSignedInteger | kAudioFormatFlagIsPacked,
  mBytesPerPacket: 4, mFramesPerPacket: 1, mBytesPerFrame: 4, mChannelsPerFrame: 2, mBitsPerChannel: 16, mReserved: 0)
var pcmFormat: CMAudioFormatDescription?
CMAudioFormatDescriptionCreate(allocator: nil, asbd: &pcm, layoutSize: 0, layout: nil, magicCookieSize: 0,
  magicCookie: nil, extensions: nil, formatDescriptionOut: &pcmFormat)
let audioInput = AVAssetWriterInput(mediaType: .audio, outputSettings: [
  AVFormatIDKey: kAudioFormatMPEG4AAC, AVNumberOfChannelsKey: 2, AVSampleRateKey: 48000, AVEncoderBitRateKey: 256_000,
], sourceFormatHint: pcmFormat)
if ios { writer.add(audioInput) }
var audioFrames: Int64 = 0

/// 無音を、[totalSeconds]秒まで、音声専用の待ち行列で書く(映像の書き込みとは、お互いを待たない)
let audioQueue = DispatchQueue(label: "audio")
let audioDone = DispatchSemaphore(value: 0)
func startSilence() {
  guard ios else { return }
  let chunk = 4800
  audioInput.requestMediaDataWhenReady(on: audioQueue) {
    while audioInput.isReadyForMoreMediaData {
      if Double(audioFrames) / 48000 >= totalSeconds {
        audioInput.markAsFinished()
        audioDone.signal()
        return
      }
      var block: CMBlockBuffer?
      CMBlockBufferCreateWithMemoryBlock(allocator: nil, memoryBlock: nil, blockLength: chunk * 4, blockAllocator: nil,
        customBlockSource: nil, offsetToData: 0, dataLength: chunk * 4, flags: kCMBlockBufferAssureMemoryNowFlag, blockBufferOut: &block)
      CMBlockBufferFillDataBytes(with: 0, blockBuffer: block!, offsetIntoDestination: 0, dataLength: chunk * 4)
      var sample: CMSampleBuffer?
      CMAudioSampleBufferCreateReadyWithPacketDescriptions(allocator: nil, dataBuffer: block!, formatDescription: pcmFormat!,
        sampleCount: chunk, presentationTimeStamp: CMTime(value: audioFrames, timescale: 48000), packetDescriptions: nil, sampleBufferOut: &sample)
      if !audioInput.append(sample!) { fatalError("音声の書き込みに失敗: \(String(describing: writer.error))") }
      audioFrames += Int64(chunk)
    }
  }
}

guard writer.startWriting() else { fatalError("\(writer.error!)") }
writer.startSession(atSourceTime: .zero)
startSilence()

var frame = 0
var elapsed = 0.0
var previous: CGImage?
for item in list {
  autoreleasepool {
    let image = load(item[0])
    let start = elapsed
    elapsed += Double(item[1])!
    let fading = item[2] == "1" ? previous : nil
    while Double(frame) / Double(fps) < elapsed - 0.0001 {
      var buffer: CVPixelBuffer?
      CVPixelBufferPoolCreatePixelBuffer(nil, adaptor.pixelBufferPool!, &buffer)
      CVPixelBufferLockBaseAddress(buffer!, [])
      let ctx = CGContext(data: CVPixelBufferGetBaseAddress(buffer!), width: W, height: H, bitsPerComponent: 8,
        bytesPerRow: CVPixelBufferGetBytesPerRow(buffer!), space: CGColorSpace(name: CGColorSpace.sRGB)!,
        bitmapInfo: CGImageAlphaInfo.noneSkipFirst.rawValue)!
      let all = CGRect(x: 0, y: 0, width: W, height: H)
      ctx.draw(image, in: all)
      // 前の場面を、薄くしながら重ねる
      let into = Double(frame) / Double(fps) - start
      if let old = fading, into < fade {
        ctx.setAlpha(1 - into / fade)
        ctx.draw(old, in: all)
      }
      CVPixelBufferUnlockBaseAddress(buffer!, [])
      while !input.isReadyForMoreMediaData {
        if writer.status == .failed { fatalError("書き込みに失敗: \(String(describing: writer.error))") }
        Thread.sleep(forTimeInterval: 0.005)
      }
      adaptor.append(buffer!, withPresentationTime: CMTime(value: CMTimeValue(frame), timescale: CMTimeScale(fps)))
      frame += 1
      if frame % 30 == 0 { FileHandle.standardError.write("frame \(frame) audio \(Double(audioFrames) / 48000)\n".data(using: .utf8)!) }
    }
    previous = image
  }
}
input.markAsFinished()
if ios { audioDone.wait() }
let done = DispatchSemaphore(value: 0)
writer.finishWriting { done.signal() }
done.wait()
if writer.status != .completed { fatalError("\(String(describing: writer.error))") }

// 確かめるための、約2.5秒ごとのコマの一覧
let gen = AVAssetImageGenerator(asset: AVURLAsset(url: output))
gen.requestedTimeToleranceBefore = .zero
gen.requestedTimeToleranceAfter = .zero
let cols = 6, rows = Int((elapsed / 2.5 / Double(cols)).rounded(.up))
let sheet = CGContext(data: nil, width: cols * 300, height: rows * 533, bitsPerComponent: 8, bytesPerRow: 0,
  space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
var i = 0
var t = 1.0
while t < elapsed {
  let image = try! gen.copyCGImage(at: CMTime(seconds: t, preferredTimescale: 600), actualTime: nil)
  sheet.draw(image, in: CGRect(x: (i % cols) * 300, y: (rows - 1 - i / cols) * 533, width: 300, height: 533))
  i += 1
  t += 2.5
}
let rep = NSBitmapImageRep(cgImage: sheet.makeImage()!)
try! rep.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: "build/demo_video/frames_sheet.png"))
print("長さ \(elapsed)秒、コマ \(list.count)枚")
