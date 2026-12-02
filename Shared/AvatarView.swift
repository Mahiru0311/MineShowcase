import SwiftUI

/// 圆形头像占位：灰渐变圆 + 「毛」字。无照片素材。
struct AvatarView: View {
    let size: CGFloat

    var body: some View {
        ZStack {
            Circle().fill(
                LinearGradient(
                    colors: [Color(red: 0.56, green: 0.56, blue: 0.59),
                             Color(red: 0.37, green: 0.37, blue: 0.41)],
                    startPoint: .topLeading, endPoint: .bottomTrailing))
            Text("毛")
                .font(.system(size: size * 0.42, weight: .bold))
                .foregroundStyle(.white)
        }
        .frame(width: size, height: size)
    }
}

/// 红色圆形播放键（全 App 仅有的 1–2 处红色主操作之一）。
struct PlayButton: View {
    let size: CGFloat

    var body: some View {
        Image(systemName: "play.fill")
            .font(.system(size: size * 0.36, weight: .semibold))
            .foregroundStyle(.white)
            .frame(width: size, height: size)
            .background(Circle().fill(Theme.accent))
    }
}
