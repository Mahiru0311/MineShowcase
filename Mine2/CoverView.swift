import SwiftUI

/// Mine 2「我的·今晚」：大封面头图式。
/// 参考：Apple Music iOS 26.4 全屏专辑设计、YouTube Music 大封面头图测试。
/// 封面下一共只留 2 个区块：正在播放一行 + 我喜欢的音乐 3 首。
struct CoverView: View {
    /// 封面下的区块数：正在播放 + 我喜欢的音乐，共 2 个。
    static let sectionCount = 2
    /// 「我喜欢的音乐」列表行数：3 首，不加「查看全部」。
    static let likedRowCount = 3

    @State private var selectedPlaylist: Playlist?

    private var likedSongs: [Song] {
        Array(SampleData.liked.songs.prefix(3))
    }

    var body: some View {
        NavigationStack {
            GeometryReader { geometry in
                ScrollView {
                    VStack(alignment: .leading, spacing: Theme.sectionSpacing) {
                        // 大封面：约占上半部 45%，圆角 24pt，下沿微暗渐变。
                        ZStack(alignment: .bottomLeading) {
                            LinearGradient(
                                colors: [Color(red: 0.42, green: 0.40, blue: 0.37),
                                         Color(red: 0.25, green: 0.24, blue: 0.22)],
                                startPoint: .topLeading, endPoint: .bottomTrailing)
                            VStack(spacing: 8) {
                                Text("晴")
                                    .font(.system(size: 72, weight: .bold))
                                    .foregroundStyle(.white.opacity(0.9))
                                Text("晴天 — 周杰伦")
                                    .font(.system(size: 17, weight: .semibold))
                                    .foregroundStyle(.white.opacity(0.9))
                            }
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            // 下沿微暗渐变，衬白字头像行。
                            LinearGradient(
                                colors: [.clear, .black.opacity(0.45)],
                                startPoint: .top, endPoint: .bottom)
                            HStack(spacing: 10) {
                                AvatarView(size: 44)
                                VStack(alignment: .leading, spacing: 3) {
                                    Text(SampleData.userName)
                                        .font(.system(size: 17, weight: .bold))
                                        .foregroundStyle(.white)
                                    Text(SampleData.favoritesCountText)
                                        .font(.system(size: 13))
                                        .foregroundStyle(.white.opacity(0.75))
                                }
                            }
                            .padding(16)
                        }
                        .frame(height: geometry.size.height * 0.45)
                        .clipShape(RoundedRectangle(cornerRadius: 24))

                        // 区块 1：正在播放一行。
                        VStack(alignment: .leading, spacing: 12) {
                            Text("正在播放")
                                .font(.system(size: 15, weight: .semibold))
                            HStack(spacing: 12) {
                                VStack(alignment: .leading, spacing: 3) {
                                    Text(SampleData.nowPlaying.title)
                                        .font(.system(size: 17, weight: .semibold))
                                    Text(SampleData.nowPlaying.artist)
                                        .font(.system(size: 14))
                                        .foregroundStyle(.secondary)
                                }
                                Spacer()
                                PlayButton(size: 44)
                            }
                        }

                        // 区块 2：我喜欢的音乐，3 首极简列表（无封面小图）。
                        VStack(alignment: .leading, spacing: 12) {
                            Text("我喜欢的音乐")
                                .font(.system(size: 15, weight: .semibold))
                            VStack(spacing: 14) {
                                ForEach(Array(likedSongs.enumerated()), id: \.element.id) { index, song in
                                    Button {
                                        selectedPlaylist = SampleData.liked
                                    } label: {
                                        HStack(spacing: 12) {
                                            Text("\(index + 1)")
                                                .font(.system(size: 15))
                                                .foregroundStyle(.secondary)
                                                .frame(width: 20)
                                            VStack(alignment: .leading, spacing: 2) {
                                                Text(song.title)
                                                    .font(.system(size: 17))
                                                Text(song.artist)
                                                    .font(.system(size: 14))
                                                    .foregroundStyle(.secondary)
                                            }
                                            Spacer()
                                        }
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                        }
                    }
                    .padding(.horizontal, Theme.pagePadding)
                    .padding(.vertical, Theme.pagePadding)
                }
            }
            .background(Color(.systemBackground))
            .navigationDestination(item: $selectedPlaylist) { playlist in
                PlaylistDetailView(playlist: playlist)
            }
        }
    }
}
