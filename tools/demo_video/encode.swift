// frames_test.dart が作ったコマを、動画にする(音は入れない)
//   swift tools/demo_video/encode.swift
import AVFoundation
import AppKit

let W = 1080, H = 1920, fps = 30
let fade = 0.35
let dir = "build/demo_video/frames/"
let output = URL(fileURLWithPath: "build/demo_video/demo_ja_moving.mp4")

let list = try! String(contentsOfFile: dir + "list.tsv", encoding: .utf8)
  .split(separator: "\n").map { $0.split(separator: "\t").map(String.init) }

func load(_ name: String) -> CGImage {
  let source = CGImageSourceCreateWithURL(URL(fileURLWithPath: dir + name) as CFURL, nil)!
  return CGImageSourceCreateImageAtIndex(source, 0, nil)!
}

try? FileManager.default.removeItem(at: output)
let writer = try! AVAssetWriter(outputURL: output, fileType: .mp4)
let input = AVAssetWriterInput(mediaType: .video, outputSettings: [
  AVVideoCodecKey: AVVideoCodecType.h264, AVVideoWidthKey: W, AVVideoHeightKey: H,
  AVVideoCompressionPropertiesKey: [AVVideoAverageBitRateKey: 8_000_000],
])
let adaptor = AVAssetWriterInputPixelBufferAdaptor(assetWriterInput: input, sourcePixelBufferAttributes: [
  kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32ARGB,
  kCVPixelBufferWidthKey as String: W, kCVPixelBufferHeightKey as String: H,
])
writer.add(input)
guard writer.startWriting() else { fatalError("\(writer.error!)") }
writer.startSession(atSourceTime: .zero)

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
      while !input.isReadyForMoreMediaData { Thread.sleep(forTimeInterval: 0.005) }
      adaptor.append(buffer!, withPresentationTime: CMTime(value: CMTimeValue(frame), timescale: CMTimeScale(fps)))
      frame += 1
    }
    previous = image
  }
}
input.markAsFinished()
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
