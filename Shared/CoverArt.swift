import SwiftUI

/// 封面配色：低饱和暖灰，不抢红色强调色（不用紫 / 蓝 / 高饱和撞色）。
enum CoverPalette {
    static let pairs: [(top: Color, bottom: Color)] = [
        (Color(red: 0.45, green: 0.42, blue: 0.38), Color(red: 0.30, green: 0.28, blue: 0.25)), // 暖石
        (Color(red: 0.42, green: 0.47, blue: 0.44), Color(red: 0.27, green: 0.32, blue: 0.29)), // 灰绿
        (Color(red: 0.62, green: 0.42, blue: 0.35), Color(red: 0.44, green: 0.29, blue: 0.24)), // 陶土
        (Color(red: 0.50, green: 0.50, blue: 0.38), Color(red: 0.34, green: 0.35, blue: 0.25)), // 橄榄
        (Color(red: 0.38, green: 0.38, blue: 0.40), Color(red: 0.23, green: 0.23, blue: 0.25)), // 暖炭
        (Color(red: 0.66, green: 0.45, blue: 0.45), Color(red: 0.47, green: 0.31, blue: 0.32)), // 暗粉
    ]

    static func pair(for index: Int) -> (top: Color, bottom: Color) {
        pairs[index % pairs.count]
    }
}

/// 方形封面：低饱和渐变 + 一个大字，无图片素材。
struct CoverArt: View {
    let index: Int
    /// 封面上的大字（一般取歌单名首字）。
    let glyph: String

    var body: some View {
        let pair = CoverPalette.pair(for: index)
        ZStack {
            LinearGradient(
                colors: [pair.top, pair.bottom],
                startPoint: .topLeading, endPoint: .bottomTrailing)
            Text(glyph)
                .font(.system(size: 44, weight: .bold))
                .foregroundStyle(.white.opacity(0.85))
            Image(systemName: "music.note")
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(.white.opacity(0.6))
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomTrailing)
                .padding(10)
        }
    }
}
