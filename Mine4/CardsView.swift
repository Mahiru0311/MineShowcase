import SwiftUI

/// Mine 4 的卡片数据：1 大 + 2 小，共 3 张。
enum CardsData {
    /// 卡片总数：1 大 + 2 小。
    static let cardCount = 3

    /// 大卡片：我喜欢的音乐，封面拼图用《晴天》《江南》《孤勇者》《稻香》。
    static let bigPlaylist = SampleData.liked
    static let bigCollageGlyphs = ["晴", "江", "孤", "稻"]

    /// 小卡片 1：最近播放《夜曲 — 周杰伦》。
    static let smallRecent = SampleData.recent
    /// 小卡片 2：我的歌单「跑步歌单 · 24 首」。
    static let smallPlaylists = SampleData.running
}

/// Mine 4「我的·卡片」：一张大卡 + 一行小卡。
/// 参考：Spotify 2023 年测试的卡片式 Profile、Tidal My Collection 方形封面卡片感。
struct CardsView: View {
    @State private var selectedPlaylist: Playlist?

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: Theme.sectionSpacing) {
                    // 顶部：左大名字 28pt 加粗 + 右小圆头像 48pt。
                    HStack(alignment: .top) {
                        VStack(alignment: .leading, spacing: 6) {
                            Text(SampleData.userName)
                                .font(.system(size: 28, weight: .bold))
                            Text(SampleData.favoritesCountText)
                                .font(.system(size: 14))
                                .foregroundStyle(.secondary)
                        }
                        Spacer()
                        AvatarView(size: 48)
                    }

                    // 中部：一张大圆角卡片，占宽 90%。
                    Button {
                        selectedPlaylist = CardsData.bigPlaylist
                    } label: {
                        VStack(alignment: .leading, spacing: 14) {
                            // 封面拼图：2×2。
                            LazyVGrid(
                                columns: [GridItem(.flexible(), spacing: 4),
                                          GridItem(.flexible(), spacing: 4)],
                                spacing: 4
                            ) {
                                ForEach(Array(CardsData.bigCollageGlyphs.enumerated()), id: \.offset) { index, glyph in
                                    CoverArt(index: index, glyph: glyph)
                                        .frame(height: 76)
                                        .clipShape(RoundedRectangle(cornerRadius: 10))
                                }
                            }
                            HStack(spacing: 12) {
                                VStack(alignment: .leading, spacing: 3) {
                                    Text(CardsData.bigPlaylist.name)
                                        .font(.system(size: 17, weight: .semibold))
                                    Text(CardsData.bigPlaylist.countText)
                                        .font(.system(size: 14))
                                        .foregroundStyle(.secondary)
                                }
                                Spacer()
                                PlayButton(size: 44)
                            }
                        }
                        .padding(16)
                        .background(
                            RoundedRectangle(cornerRadius: 24)
                                .fill(Color(.secondarySystemBackground)))
                    }
                    .buttonStyle(.plain)
                    .frame(maxWidth: .infinity)
                    .padding(.horizontal, 16)

                    // 底部：一行 2 张小卡片，到此结束。
                    HStack(spacing: 16) {
                        SmallCardView(
                            title: "最近播放",
                            subtitle: "夜曲 — 周杰伦",
                            glyph: "夜",
                            coverIndex: 1
                        ) {
                            selectedPlaylist = CardsData.smallRecent
                        }
                        SmallCardView(
                            title: "我的歌单",
                            subtitle: "跑步歌单 · 24 首",
                            glyph: "跑",
                            coverIndex: 3
                        ) {
                            selectedPlaylist = CardsData.smallPlaylists
                        }
                    }
                }
                .padding(Theme.pagePadding)
            }
            .background(Color(.systemBackground))
            .navigationDestination(item: $selectedPlaylist) { playlist in
                PlaylistDetailView(playlist: playlist)
            }
        }
    }
}

/// 一张小卡：一张封面 + 2 行字，不再带小列表。
private struct SmallCardView: View {
    let title: String
    let subtitle: String
    let glyph: String
    let coverIndex: Int
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            VStack(alignment: .leading, spacing: 10) {
                CoverArt(index: coverIndex, glyph: glyph)
                    .aspectRatio(1, contentMode: .fit)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                VStack(alignment: .leading, spacing: 3) {
                    Text(title)
                        .font(.system(size: 15, weight: .semibold))
                    Text(subtitle)
                        .font(.system(size: 13))
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                }
            }
            .padding(12)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color(.secondarySystemBackground)))
        }
        .buttonStyle(.plain)
    }
}
