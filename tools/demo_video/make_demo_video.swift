// 掲載画像から、縦型(1080×1920)の紹介動画を作る。音は入れない
//   swift tools/demo_video/make_demo_video.swift
// 素材: build/store_screenshots/release/android/ / 出力: build/demo_video/
import AVFoundation
import AppKit

let W = 1080, H = 1920, fps = 30
let fade = 0.5
let source = "build/store_screenshots/release/android/"
let output = URL(fileURLWithPath: "build/demo_video/demo_ja.mp4")

let navy = NSColor(srgbRed: 0x3F/255.0, green: 0x58/255.0, blue: 0x79/255.0, alpha: 1)
let page = NSColor(srgbRed: 1, green: 0xF7/255.0, blue: 0xF5/255.0, alpha: 1)

/// 画像を1枚作る(座標は左下が原点)
func canvas(_ draw: () -> Void) -> CGImage {
  let ctx = CGContext(data: nil, width: W, height: H, bitsPerComponent: 8, bytesPerRow: 0,
    space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
  NSGraphicsContext.saveGraphicsState()
  NSGraphicsContext.current = NSGraphicsContext(cgContext: ctx, flipped: false)
  draw()
  NSGraphicsContext.restoreGraphicsState()
  return ctx.makeImage()!
}

func text(_ s: String, size: CGFloat, color: NSColor, top: CGFloat, bold: Bool = true) {
  let style = NSMutableParagraphStyle()
  style.alignment = .center
  style.lineSpacing = size * 0.3
  let font = NSFont(name: bold ? "HiraginoSans-W7" : "HiraginoSans-W4", size: size)!
  let a = NSAttributedString(string: s, attributes: [.font: font, .foregroundColor: color, .paragraphStyle: style])
  let height = a.boundingRect(with: NSSize(width: W - 80, height: H), options: .usesLineFragmentOrigin).height
  a.draw(with: NSRect(x: 40, y: CGFloat(H) - top - height, width: CGFloat(W - 80), height: height), options: .usesLineFragmentOrigin)
}

func fill(_ color: NSColor) { color.setFill(); NSRect(x: 0, y: 0, width: W, height: H).fill() }

func shot(_ name: String) -> CGImage {
  let image = NSImage(contentsOfFile: source + name)!
  return canvas { image.draw(in: NSRect(x: 0, y: 0, width: W, height: H)) }
}

let opening = canvas {
  fill(navy)
  text("日記、\n続いていますか？", size: 100, color: .white, top: 640)
  text("書くことを思い出せない人へ", size: 48, color: NSColor.white.withAlphaComponent(0.85), top: 1080, bold: false)
}

let ending = canvas {
  fill(navy)
  let icon = NSImage(contentsOfFile: source + "play_store_512.png")!
  let r = NSRect(x: (W - 360) / 2, y: H - 480 - 360, width: 360, height: 360)
  NSGraphicsContext.saveGraphicsState()
  NSBezierPath(roundedRect: r, xRadius: 80, yRadius: 80).addClip()
  icon.draw(in: r)
  NSGraphicsContext.restoreGraphicsState()
  text("あなたの軌跡", size: 100, color: .white, top: 940)
  text("サクッと記録・日記・振り返り", size: 48, color: NSColor.white.withAlphaComponent(0.85), top: 1110, bold: false)
  text("Google Playで\n「あなたの軌跡」を検索", size: 56, color: .white, top: 1320)
}

// (画像, 秒)。売りどころの順: 全体 → AI日記 → 地図 → 振り返り → Xの投稿
let scenes: [(CGImage, Double)] = [
  (opening, 3.0),
  (shot("01.png"), 4.0),
  (shot("02.png"), 4.5),
  (shot("03.png"), 4.0),
  (shot("04.png"), 4.5),
  (shot("08.png"), 3.5),
  (shot("07.png"), 4.0),
  (shot("06.png"), 4.0),
  (shot("05.png"), 3.5),
  (ending, 4.5),
]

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

/// 少しずつ大きくしながら描く
func draw(_ ctx: CGContext, _ image: CGImage, progress: Double, alpha: Double) {
  let scale = 1.0 + 0.04 * progress
  let w = Double(W) * scale, h = Double(H) * scale
  ctx.setAlpha(alpha)
  ctx.draw(image, in: CGRect(x: (Double(W) - w) / 2, y: (Double(H) - h) / 2, width: w, height: h))
}

var starts: [Double] = []
var total = 0.0
for s in scenes { starts.append(total); total += s.1 }

for frame in 0..<Int(total * Double(fps)) {
  let t = Double(frame) / Double(fps)
  let i = starts.lastIndex(where: { $0 <= t })!
  var buffer: CVPixelBuffer?
  CVPixelBufferPoolCreatePixelBuffer(nil, adaptor.pixelBufferPool!, &buffer)
  CVPixelBufferLockBaseAddress(buffer!, [])
  let ctx = CGContext(data: CVPixelBufferGetBaseAddress(buffer!), width: W, height: H, bitsPerComponent: 8,
    bytesPerRow: CVPixelBufferGetBytesPerRow(buffer!), space: CGColorSpace(name: CGColorSpace.sRGB)!,
    bitmapInfo: CGImageAlphaInfo.noneSkipFirst.rawValue)!
  ctx.interpolationQuality = .high
  let into = t - starts[i]
  draw(ctx, scenes[i].0, progress: into / scenes[i].1, alpha: 1)
  // 前の場面を、薄くしながら重ねる
  if i > 0 && into < fade { draw(ctx, scenes[i - 1].0, progress: 1, alpha: 1 - into / fade) }
  CVPixelBufferUnlockBaseAddress(buffer!, [])
  while !input.isReadyForMoreMediaData { Thread.sleep(forTimeInterval: 0.005) }
  adaptor.append(buffer!, withPresentationTime: CMTime(value: CMTimeValue(frame), timescale: CMTimeScale(fps)))
}
input.markAsFinished()
let done = DispatchSemaphore(value: 0)
writer.finishWriting { done.signal() }
done.wait()
if writer.status != .completed { fatalError("\(String(describing: writer.error))") }

// 確かめるための、場面の中ほどのコマの一覧
let gen = AVAssetImageGenerator(asset: AVURLAsset(url: output))
gen.requestedTimeToleranceBefore = .zero
gen.requestedTimeToleranceAfter = .zero
let sheet = CGContext(data: nil, width: 5 * 360, height: 2 * 640, bitsPerComponent: 8, bytesPerRow: 0,
  space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
for (i, s) in scenes.enumerated() {
  let image = try! gen.copyCGImage(at: CMTime(seconds: starts[i] + s.1 * 0.6, preferredTimescale: 600), actualTime: nil)
  sheet.draw(image, in: CGRect(x: (i % 5) * 360, y: (1 - i / 5) * 640, width: 360, height: 640))
}
let rep = NSBitmapImageRep(cgImage: sheet.makeImage()!)
try! rep.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: "build/demo_video/frames.png"))
print("長さ \(total)秒")
