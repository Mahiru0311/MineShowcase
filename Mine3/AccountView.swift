import SwiftUI

/// 一行列表项（Mine 3）。
struct AccountRow: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let icon: String
    /// 右侧小灰数字 / 文字；nil 则不显示。
    let trailing: String?
    let playlist: Playlist?
}

/// Mine 3 的行数据：我的音乐组 3 行，设置组 2 行，共 5 行。
enum AccountData {
    static let musicRows: [AccountRow] = [
        AccountRow(name: "我喜欢的音乐", icon: "heart.fill", trailing: "128 首", playlist: SampleData.liked),
        AccountRow(name: "最近播放", icon: "clock.fill", trailing: "37 首", playlist: SampleData.recent),
        AccountRow(name: "本地音乐", icon: "arrow.down.circle.fill", trailing: "46 首", playlist: SampleData.local),
    ]

    static let settingsRows: [AccountRow] = [
        AccountRow(name: "外观", icon: "sun.max.fill", trailing: "浅色", playlist: nil),
        AccountRow(name: "关于", icon: "info.circle.fill", trailing: "MineShowcase · v0.1.0", playlist: nil),
    ]
}

/// Mine 3「我的·账号」：极简列表式账号风。
/// 参考：Apple Music iOS 26.4 新版 Apple Account 页（分组归类、圆角白底行、
/// 大留白）、Apple HIG《Managing accounts》《Icons》。
struct AccountView: View {
    var body: some View {
        NavigationStack {
            List {
                // 顶部身份行：左 64pt 圆头像，右名字 17pt 加粗 + 一行小字。
                Section {
                    HStack(spacing: 14) {
                        AvatarView(size: 64)
                        VStack(alignment: .leading, spacing: 4) {
                            Text(SampleData.userName)
                                .font(.system(size: 17, weight: .bold))
                            Text(SampleData.identityLine)
                                .font(.system(size: 13))
                                .foregroundStyle(.secondary)
                        }
                    }
                    .padding(.vertical, 4)
                }

                // 第 1 组：我的音乐，3 行，红色 SF Symbols 细线小图标。
                Section("我的音乐") {
                    ForEach(AccountData.musicRows) { row in
                        if let playlist = row.playlist {
                            NavigationLink(value: playlist) {
                                AccountRowView(row: row, iconColor: Theme.accent)
                            }
                        }
                    }
                }

                // 第 2 组：设置，2 行，图标灰色。
                Section("设置") {
                    ForEach(AccountData.settingsRows) { row in
                        AccountRowView(row: row, iconColor: .secondary)
                    }
                }
            }
            .listStyle(.insetGrouped)
            .navigationDestination(for: Playlist.self) { playlist in
                PlaylistDetailView(playlist: playlist)
            }
        }
    }
}

private struct AccountRowView: View {
    let row: AccountRow
    let iconColor: Color

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: row.icon)
                .font(.system(size: 17, weight: .semibold))
                .foregroundStyle(iconColor)
                .frame(width: 24)
            Text(row.name)
                .font(.system(size: 17))
            Spacer()
            if let trailing = row.trailing {
                Text(trailing)
                    .font(.system(size: 14))
                    .foregroundStyle(.secondary)
            }
        }
    }
}
