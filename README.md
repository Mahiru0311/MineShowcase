# MineShowcase

5 个独立的「我的」页面设计，每个一个 IPA，装上一个一个挑。
全新 SwiftUI 应用，从零写，不是 fork。iOS 底线 26.0，Xcode 26，只用 SPM。
IPA 不签名，走 TrollStore / AltStore 安装。

通用规则：浅色底 `systemBackground`（深色跟随系统）；强调色全 App 只用
`#FA2D48`；图标全部 SF Symbols；每页 = 头像 + 名字 + 最多 2–3 个区块，
留白干净；每个 IPA 只做一页静态「我的」页 + 点封面/行进一个极简二级页
（歌单内 3–5 首歌），不做登录、不做同步、不做统计。

## 5 个设计

| # | IPA / scheme | 显示名 | Bundle ID | 设计 | 参考了谁 |
|---|---|---|---|---|---|
| 1 | Mine1 | 我的·蜂窝 | `com.mineshowcase.honeycomb` | Apple Watch Grid View 蜂窝 + 鱼眼缩放，整页可拖动的蜂窝图标阵（19 格，中央最大是正在播放《晴天》） | WatchSpringboard-Prototype（交互感觉）、HexGrid（ksemianov，MIT，Layout 协议排蜂窝）、Kodeco 第 10 章（cube 坐标数学） |
| 2 | Mine2 | 我的·今晚 | `com.mineshowcase.cover` | 大封面头图式「今晚在听」：大封面占上半部 45%，左下角叠头像 + 名字；下面只留「正在播放」一行 + 「我喜欢的音乐」3 首 | Apple Music iOS 26.4 全屏专辑设计、YouTube Music 大封面头图测试 |
| 3 | Mine3 | 我的·账号 | `com.mineshowcase.account` | 极简列表式账号风：一行身份行 +「我的音乐」组 3 行 +「设置」组 2 行 | Apple Music iOS 26.4 新版 Apple Account 页、Apple HIG《Managing accounts》《Icons》 |
| 4 | Mine4 | 我的·卡片 | `com.mineshowcase.cards` | 卡片式：一张大卡（我喜欢的音乐，封面拼图）+ 一行 2 张小卡（最近播放 / 我的歌单） | Spotify 2023 年测试的卡片式 Profile、Tidal My Collection 方形封面卡片感 |
| 5 | Mine5 | 我的·封面墙 | `com.mineshowcase.wall` | 照片墙式：顶部居中头像 + 名字，下面一面 2 列 × 3 行封面墙，6 张就是全部 | 网易云音乐新版「我的」歌单区（两列并排）、Tidal 网页版 My Collection 网格、Behance FAEDED Bento 格子 |

设计调研全文（每家解剖、未验证清单、信息来源）见
`REFERENCES.md`（研究来源，不随 IPA 发）。

## 构建

```sh
# 测试某一个（iOS Simulator）
xcodebuild test -project MineShowcase.xcodeproj -scheme Mine1 \
  -destination 'platform=iOS Simulator,name=iPhone 17,OS=latest'

# 未签名 IPA（Release），IPA 文件名按 scheme 算出
xcodebuild -project MineShowcase.xcodeproj -scheme Mine1 \
  -configuration Release -destination 'generic/platform=iOS' \
  CODE_SIGNING_ALLOWED=NO
```

CI（`.github/workflows/ci.yml`）与 IPA（`.github/workflows/ios-ipa.yml`）
均跑在 `macos-26-intel` 上，5 个 scheme 用 matrix 跑。

## 版本

版本 0.1.0，build 号 = commit 数。
