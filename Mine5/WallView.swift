import SwiftUI

/// Mine 5「我的·封面墙」：照片墙式，2 列 × 3 行。
/// 参考：网易云音乐新版「我的」歌单区（两列并排）、Tidal 网页版
/// My Collection 网格、Behance FAEDED Bento 格子。
struct WallView: View {
    @State private var selectedPlaylist: Playlist?

    private let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16),
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: Theme.sectionSpacing) {
                    // 顶部居中：72pt 头像 + 名字居中 + 一行小字，只占约 140pt 高。
                    VStack(spacing: 10) {
                        AvatarView(size: 72)
                        Text(SampleData.userName)
                            .font(.system(size: 20, weight: .bold))
                        Text(SampleData.playlistsCountText)
                            .font(.system(size: 13))
                            .foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.top, 8)

                    // 封面墙：2 列 × 3 行，6 张就是全部内容。
                    LazyVGrid(columns: columns, spacing: 20) {
                        ForEach(SampleData.wallPlaylists) { playlist in
                            Button {
                                selectedPlaylist = playlist
                            } label: {
                                VStack(alignment: .leading, spacing: 8) {
                                    CoverArt(index: playlist.coverIndex,
                                             glyph: String(playlist.name.prefix(1)))
                                        .aspectRatio(1, contentMode: .fit)
                                        .clipShape(RoundedRectangle(cornerRadius: 16))
                                    // 封面下只写歌单名，不写首数 + 播放量。
                                    Text(playlist.name)
                                        .font(.system(size: 14, weight: .medium))
                                        .lineLimit(1)
                                }
                            }
                            .buttonStyle(.plain)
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
