import Foundation

/// 一首歌（样例数据）。
struct Song: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let artist: String
}

/// 一个歌单（样例数据）。二级页只列 3–5 首歌。
struct Playlist: Identifiable, Hashable {
    let id = UUID()
    let name: String
    /// 例如 "128 首"
    let countText: String
    /// SF Symbol
    let icon: String
    let songs: [Song]
    /// 封面配色下标（见 CoverPalette）
    let coverIndex: Int
}

enum SampleData {
    static let userName = "毛毛"
    static let favoritesCountText = "收藏 128 首"
    static let playlistsCountText = "歌单 6 个"
    static let identityLine = "收藏 128 首 · 歌单 6 个"

    static let liked = Playlist(
        name: "我喜欢的音乐", countText: "128 首", icon: "heart.fill",
        songs: [
            Song(title: "晴天", artist: "周杰伦"),
            Song(title: "江南", artist: "林俊杰"),
            Song(title: "孤勇者", artist: "陈奕迅"),
            Song(title: "稻香", artist: "周杰伦"),
            Song(title: "夜曲", artist: "周杰伦"),
        ],
        coverIndex: 0)

    static let recent = Playlist(
        name: "最近播放", countText: "37 首", icon: "clock.fill",
        songs: [
            Song(title: "夜曲", artist: "周杰伦"),
            Song(title: "晴天", artist: "周杰伦"),
            Song(title: "江南", artist: "林俊杰"),
        ],
        coverIndex: 1)

    static let local = Playlist(
        name: "本地音乐", countText: "46 首", icon: "arrow.down.circle.fill",
        songs: [
            Song(title: "稻香", artist: "周杰伦"),
            Song(title: "夜曲", artist: "周杰伦"),
            Song(title: "晴天", artist: "周杰伦"),
        ],
        coverIndex: 2)

    static let running = Playlist(
        name: "跑步歌单", countText: "24 首", icon: "figure.run",
        songs: [
            Song(title: "孤勇者", artist: "陈奕迅"),
            Song(title: "倔强", artist: "五月天"),
            Song(title: "稻香", artist: "周杰伦"),
        ],
        coverIndex: 3)

    static let sleep = Playlist(
        name: "睡前轻音乐", countText: "18 首", icon: "moon.fill",
        songs: [
            Song(title: "夜曲", artist: "周杰伦"),
            Song(title: "遇见", artist: "孙燕姿"),
            Song(title: "勇气", artist: "梁静茹"),
        ],
        coverIndex: 4)

    static let cantonese = Playlist(
        name: "粤语精选", countText: "32 首", icon: "music.note",
        songs: [
            Song(title: "十年", artist: "陈奕迅"),
            Song(title: "孤勇者", artist: "陈奕迅"),
            Song(title: "演员", artist: "薛之谦"),
        ],
        coverIndex: 5)

    static let rain = Playlist(
        name: "雨天歌单", countText: "15 首", icon: "cloud.rain.fill",
        songs: [
            Song(title: "晴天", artist: "周杰伦"),
            Song(title: "遇见", artist: "孙燕姿"),
            Song(title: "夜曲", artist: "周杰伦"),
        ],
        coverIndex: 1)

    static let jay = Playlist(
        name: "周杰伦精选", countText: "21 首", icon: "star.fill",
        songs: [
            Song(title: "晴天", artist: "周杰伦"),
            Song(title: "稻香", artist: "周杰伦"),
            Song(title: "夜曲", artist: "周杰伦"),
        ],
        coverIndex: 2)

    static let daily = Playlist(
        name: "每日推荐", countText: "30 首", icon: "sparkles",
        songs: [
            Song(title: "江南", artist: "林俊杰"),
            Song(title: "晴天", artist: "周杰伦"),
            Song(title: "孤勇者", artist: "陈奕迅"),
        ],
        coverIndex: 3)

    static let myPlaylists = Playlist(
        name: "我的歌单", countText: "6 个歌单", icon: "square.stack.fill",
        songs: [
            Song(title: "晴天", artist: "周杰伦"),
            Song(title: "江南", artist: "林俊杰"),
            Song(title: "孤勇者", artist: "陈奕迅"),
        ],
        coverIndex: 4)

    /// 封面墙的 6 张封面（Mine 5），顺序即墙上的顺序。
    static let wallPlaylists: [Playlist] = [liked, running, sleep, cantonese, jay, rain]

    /// 正在播放（Mine 1 中央、Mine 2 封面）。
    static let nowPlaying = Song(title: "晴天", artist: "周杰伦")
}
