import SwiftUI
import HexGrid

/// 蜂窝里的一格。HexGrid 只负责排成蜂窝，鱼眼缩放自己加。
struct HoneycombItem: Identifiable, Hashable, OffsetCoordinateProviding {
    let id = UUID()
    let row: Int
    let col: Int
    let title: String
    let icon: String
    /// 中央格（正在播放）唯一用红色。
    let isCenter: Bool
    let playlist: Playlist

    var offsetCoordinate: OffsetCoordinate {
        OffsetCoordinate(row: row, col: col)
    }
}

/// 蜂窝数据：3 / 4 / 5 / 4 / 3 共 19 格，中央是正在播放《晴天》。
enum HoneycombData {
    static let items: [HoneycombItem] = [
        HoneycombItem(row: 0, col: 0, title: "日推", icon: "sparkles", isCenter: false, playlist: SampleData.daily),
        HoneycombItem(row: 0, col: 1, title: "跑步歌单", icon: "figure.run", isCenter: false, playlist: SampleData.running),
        HoneycombItem(row: 0, col: 2, title: "睡前歌单", icon: "moon.fill", isCenter: false, playlist: SampleData.sleep),
        HoneycombItem(row: 1, col: 0, title: "周杰伦", icon: "music.mic", isCenter: false, playlist: SampleData.jay),
        HoneycombItem(row: 1, col: 1, title: "林俊杰", icon: "music.mic", isCenter: false, playlist: SampleData.liked),
        HoneycombItem(row: 1, col: 2, title: "陈奕迅", icon: "music.mic", isCenter: false, playlist: SampleData.cantonese),
        HoneycombItem(row: 1, col: 3, title: "五月天", icon: "music.mic", isCenter: false, playlist: SampleData.running),
        HoneycombItem(row: 2, col: 0, title: "我喜欢的音乐", icon: "heart.fill", isCenter: false, playlist: SampleData.liked),
        HoneycombItem(row: 2, col: 1, title: "最近播放", icon: "clock.fill", isCenter: false, playlist: SampleData.recent),
        HoneycombItem(row: 2, col: 2, title: "晴天", icon: "play.fill", isCenter: true, playlist: SampleData.liked),
        HoneycombItem(row: 2, col: 3, title: "本地音乐", icon: "arrow.down.circle.fill", isCenter: false, playlist: SampleData.local),
        HoneycombItem(row: 2, col: 4, title: "粤语歌单", icon: "music.note", isCenter: false, playlist: SampleData.cantonese),
        HoneycombItem(row: 3, col: 0, title: "孙燕姿", icon: "music.mic", isCenter: false, playlist: SampleData.sleep),
        HoneycombItem(row: 3, col: 1, title: "梁静茹", icon: "music.mic", isCenter: false, playlist: SampleData.sleep),
        HoneycombItem(row: 3, col: 2, title: "李荣浩", icon: "music.mic", isCenter: false, playlist: SampleData.cantonese),
        HoneycombItem(row: 3, col: 3, title: "薛之谦", icon: "music.mic", isCenter: false, playlist: SampleData.cantonese),
        HoneycombItem(row: 4, col: 0, title: "雨天歌单", icon: "cloud.rain.fill", isCenter: false, playlist: SampleData.rain),
        HoneycombItem(row: 4, col: 1, title: "周杰伦精选", icon: "star.fill", isCenter: false, playlist: SampleData.jay),
        HoneycombItem(row: 4, col: 2, title: "我的歌单", icon: "square.stack.fill", isCenter: false, playlist: SampleData.myPlaylists),
    ]

    /// 中央格（正在播放）。
    static let centerItem = items.first(where: \.isCenter)
}

/// 平顶六边形（flat-top），与 HexGrid 的排布一致。
struct HexagonShape: Shape {
    func path(in rect: CGRect) -> Path {
        let radius = min(rect.width / 2, rect.height / sqrt(3))
        let center = CGPoint(x: rect.midX, y: rect.midY)
        var path = Path()
        for i in 0..<6 {
            let angle = Double(i) * .pi / 3
            let point = CGPoint(
                x: center.x + radius * cos(angle),
                y: center.y + radius * sin(angle))
            if i == 0 {
                path.move(to: point)
            } else {
                path.addLine(to: point)
            }
        }
        path.closeSubpath()
        return path
    }
}

/// 蜂窝里的一格：只改 scaleEffect，不改位置、不重排。
/// 鱼眼用 visualEffect 直接读自身全局位置算，不用 matchedGeometryEffect，
/// 也不用每格挂手势（拖动只有一个 DragGesture，在整块蜂窝上）。
struct HoneycombCell: View {
    let item: HoneycombItem
    /// 蜂窝区的全局中心点。
    let center: CGPoint
    let onSelect: (HoneycombItem) -> Void

    var body: some View {
        ZStack {
            HexagonShape()
                .fill(item.isCenter ? Theme.accent : Color(.systemGray5))
            VStack(spacing: 3) {
                Image(systemName: item.icon)
                    .font(.system(size: 20, weight: .semibold))
                Text(item.title)
                    .font(.system(size: 11, weight: .semibold))
                    .lineLimit(1)
                    .minimumScaleFactor(0.75)
            }
            .foregroundStyle(item.isCenter ? .white : .primary)
            .padding(.horizontal, 6)
        }
        .frame(width: 78, height: 78)
        .clipShape(HexagonShape())
        // 命中区（78×78 方形）比六边形视觉大 4–6pt。
        .contentShape(Rectangle())
        .visualEffect { content, proxy in
            let frame = proxy.frame(in: .global)
            let distance = hypot(frame.midX - center.x, frame.midY - center.y)
            // 平滑衰减：max(0, 1 − d/radius) 再平方；中心约 1.45×，边缘 1.0×。
            let radius: CGFloat = 180
            let falloff = max(0, 1 - distance / radius)
            let scale = 1 + 0.45 * falloff * falloff
            return content
                .scaleEffect(scale)
                .opacity(0.65 + 0.35 * falloff)
        }
        .onTapGesture { onSelect(item) }
    }
}

/// Mine 1「我的·蜂窝」：整页就是可拖动的蜂窝图标阵。
/// 参考：WatchSpringboard-Prototype（交互感觉）、HexGrid（ksemianov，MIT，
/// Layout 协议排蜂窝）、Kodeco 第 10 章（cube 坐标数学）。
struct HoneycombView: View {
    @State private var offset = CGSize.zero
    @State private var dragOffset = CGSize.zero
    @State private var selectedPlaylist: Playlist?

    /// 拖动夹在 ±140pt 内，松手轻微回弹。
    private func clamped(_ size: CGSize) -> CGSize {
        CGSize(width: min(max(size.width, -140), 140),
               height: min(max(size.height, -140), 140))
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // 顶部只占约 96pt：56pt 小圆头像左 + 名字 + 一行小字。
                HStack(spacing: 12) {
                    AvatarView(size: 56)
                    VStack(alignment: .leading, spacing: 4) {
                        Text(SampleData.userName)
                            .font(.system(size: 20, weight: .bold))
                        Text(SampleData.identityLine)
                            .font(.system(size: 13))
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                }
                .padding(.horizontal, Theme.pagePadding)
                .padding(.vertical, 16)

                // 其余全部是蜂窝区：一个 DragGesture 驱动整个蜂窝的 offset，
                // 不用 ScrollView 套，不给每个图标挂手势。
                GeometryReader { geometry in
                    let frame = geometry.frame(in: .global)
                    let center = CGPoint(x: frame.midX, y: frame.midY)
                    HexGrid(HoneycombData.items, id: \.id, spacing: 8) { item in
                        HoneycombCell(item: item, center: center) { selected in
                            selectedPlaylist = selected.playlist
                        }
                    }
                    .offset(x: offset.width + dragOffset.width,
                            y: offset.height + dragOffset.height)
                    .animation(.interactiveSpring(response: 0.3, dampingFraction: 0.8),
                               value: dragOffset)
                    .gesture(
                        DragGesture()
                            .onChanged { value in
                                dragOffset = value.translation
                            }
                            .onEnded { value in
                                withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) {
                                    offset = clamped(CGSize(
                                        width: offset.width + value.translation.width,
                                        height: offset.height + value.translation.height))
                                    dragOffset = .zero
                                }
                            }
                    )
                }
            }
            .background(Color(.systemBackground))
            .navigationDestination(item: $selectedPlaylist) { playlist in
                PlaylistDetailView(playlist: playlist)
            }
        }
    }
}
