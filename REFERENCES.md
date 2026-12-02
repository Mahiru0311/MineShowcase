# MineShowcase — 「我的」页调研报告

- 日期：2026-12-02
- 目的：为 5 个独立的「我的」页 IPA 做设计选片（每个 IPA 一个设计，装上一个一个挑）。只做研究，不写应用代码。
- 约束（用户已定，不可违背）：简单好看为主，不塞东西；每页 = 头像 + 名字 + 最多 2–3 个区块，留白干净；强调色只用红色 `#FA2D48`，不用紫色/蓝色；图标也要好看；目标真机 iPhone 17 / iOS 27.0.1，iOS 底线 26.0；SwiftUI。
- 只借设计思路，不抄代码、不照搬任何一家界面原样。

## 验证说明（先读这段，再信下面的细节）

本次调研用的是公开网页搜索 + 文章正文 + 官方帮助页，没有在真机上逐个打开 8 个 App 逐屏截图核对，也没有登录任何账号。

- **已读文字描述**：读到了文章/官方页对界面的文字描述，可信度较高，但细节（头像精确尺寸、间距）未逐像素核对。
- **二手截图描述**：搜索结果里有第三方对截图的文字转述（例如 Threads 帖子的图片摘要），转述了什么就写什么，不补脑。
- **未验证**：没找到当前版本的可靠界面描述，或找到的资料太旧（2020 年前后），该 App 的细节一律写「未验证」，不编。

凡是下面写了具体像素、精确间距或「当前版就是这样」的，都是不可信的——本报告不写这类数字，只写排布关系（谁在上、谁在下、几个区块、什么风格）。

---

## 一、每个 App 的「我的」页解剖

### 1. Apple Music — iOS 26 账号页（Account）

- 入口不是底部 Tab，而是首页右上角圆形头像，点开即 Apple Account 页；iOS 26.4 起 Music / Podcasts / TV / App Store 共用同一套新版 Account 设计，旧版是「一堆没分组的选项」，新版按组归类，并新增「加钱 / 送礼物」等快捷入口。
- 头像在页顶，名字 + Apple Account 信息在头像下方/旁边，是「账号管理页」不是「社交主页」：没有关注者、没有公开歌单，核心是订阅管理、加钱、兑换礼品卡/兑换码、家庭设置。
- 区块很少、分组清晰，每组是圆角白底列表行，留白大、字重克制；iOS 26 的液态玻璃只体现在底部 Tab/迷你播放器的胶囊上，Account 页本身很素。
- 颜色：系统黑白灰 + 红色点缀（Apple Music 品牌红），没有彩色图标阵；图标是 SF Symbols 细线风，统一、克制。
- 可借：**分组列表 + 大留白 + 一个主角（头像+名字）**。不可借：它本质是设置页，照搬会显得像「设置」不像「我的音乐」。
- 来源：9to5Mac《iOS 26.4 revamps Apple Account pages inside apps with new design》（2026-04-17，正文已读）；AppleInsider 论坛《Apple Music iOS 26 vs iOS 18》（头像在右上角、点开见订阅/家庭/兑换，正文已读）。头像精确尺寸、分组具体行数：**未验证**（9to5Mac 正文配图未逐像素读取）。

### 2. Spotify — 个人主页（Profile）

- 结构（官方帮助页原话）：显示名字、头像、全部公开歌单、最近播放的艺人、关注谁、谁关注你。入口是顶部头像 → View profile。
- 2023 年测试过一次卡片式改版（TechCrunch / Chris Messina 截图转述）：头像移到右上、名字在左放大加粗，名字下是加入时间、地点、关注/被关注数；往下是歌单与 Top 艺人，都做成圆角卡片，还有「创建歌单」「发现更多功能」卡片。但该改版当时只是小范围测试，未确认全量上线，**当前版是否如此：未验证**。
- 颜色：纯黑底 + 白字 + 绿色只用在播放按钮/Logo 上；卡片圆角大、封面图是视觉主角，文字极少。
- 可借：**左大名字 + 右小头像的非对称头 + 一张大卡片当主角**。不可借：社交数字（关注/粉丝）会把「我的」变成「社交主页」，与「简单」冲突。
- 来源：Spotify 官方帮助《Manage and customize your Spotify profile》（support.spotify.com）；Android Central / TechTimes / Android Police 关于 2023 卡片式测试的报道。

### 3. 网易云音乐 —「我的」

- 已读文字描述最完整的一家。新版（约 2023 年大改版，新浪体验文）：旧版堆砌的照片墙、音乐品味、基本信息全部移除，改成「歌单、动态、播客」三个直观区块；个人信息简化为关注、等级、听歌时长三项。
- 头部：一张个人主页背景图 + 圆形头像 + 昵称 + 会员徽章；头像下是一行小数字（关注 / 粉丝 / 等级 / 听歌时长）。2026-11-15 的一则 Threads 截图转述与之吻合：圆形头像、用户名、SVIP 徽章、5 关注 / 5 粉丝 / Lv.6 / 620 小时，下方是「最近 / 本地 / 云盘 / 会员」Tab，再往下是最近播放横滑卡片，然后是「我喜欢的音乐（30 首）」等歌单。
- 区块顺序（新版）：头部身份 → 最近播放（横滑封面）→ 创建歌单 / 收藏歌单（两列并排）。歌单用封面图 + 歌名 + 首数，信息密度高但每行只讲一件事。
- 颜色：白底（夜间黑底）+ 网易红，图标是自绘线性图标；可惜原版塞了太多入口（电台/播客/直播残留），**只借头部 + 歌单两列，不借它的入口堆叠**。
- 来源：新浪《网易云新版本尝鲜：纯粹听歌的感觉》（k.sina.cn，我的页大改版段落已读）；Threads 截图转述（2026-11-15，头像/数字/歌单结构）；快科技《网易云音乐 7.0》（2020，顶部个人模块 + 我喜欢的音乐以封面为背景，已读，仅作历史对照）。当前最新版细节：**部分未验证**（以 2023 改版 + 2026 截图转述为准）。

### 4. QQ 音乐 —「我的」

- 结构（腾讯官方隐私指引，2023-05-19）：点底部导航，页面中部显示头像、昵称；再点分别进播放历史、歌单、关注。右上角进设置/退出登录。
- 旧版体验分析（人人都是产品经理，2020，版本 9.7）：「我的页集成了账号信息与听歌记录，布局简洁清新，灰白打底 + 绿色图标」；最近播放列表每首歌后显示听歌总次数，有「最近播放设置」（最多记 200 首）；个人信息页会算音乐口味、记「那年今日」。
- 图标风格：绿色系线性小图标 + 灰白底，视觉上比网易云轻，但会员/签到/活动入口同样不少。
- 可借：**「最近播放」单独成块 + 每首歌只显示一次播放次数**的克制做法。不可借：绿色主色（与本项目只用红冲突）、会员/签到入口。
- 当前版（2025–2026）的头像大小、区块顺序、入口数量：**未验证**（找到的可靠描述停留在 2020 年分析文 + 2023 年官方指引的功能位置，近两年改版未见可靠截图描述）。

### 5. 酷狗音乐 —「我的」

- 功能结构可确认，界面细节**未验证**：底部进个人页，点头像进个人主页（可换背景图）；「我的」里有本地音乐、我的收藏、最近播放、自建/收藏歌单；概念版曾把界面减到「我的 / 发现 / 播放」三组，标准版则保留更多入口。
- 品牌色是蓝色（EID 主题设计案亦以蓝色夜空为核心），与本项目「不用蓝色」直接冲突，只借结构、不借配色。
- 可借：**「本地音乐」单独成块**的思路（Ema/酷狗用户常有本地歌，值得留一个位置，但只做一行，不展开）。不可借：蓝色主题、皮肤/装扮入口、直播/K 歌入口。
- 来源：卡饭网《酷狗音乐主页背景图怎么设置》（我的页 → 点头像 → 个人主页 → 背景）；酷狗概念版介绍（sanguogame，界面减到三组）；EID《KUGOU 酷狗音乐主题设计 蓝色浮想》（品牌蓝）。**当前标准版「我的」页的头像位置、区块数、留白：未验证。**

### 6. YouTube Music — 资料库 / 个人页

- 注意区分两个东西：右上角头像点开是 Google 账号菜单（设置/下载/历史/切换账号），真正的「我的音乐」在底部 **Library（资料库）** Tab，不是头像页。
- Library 结构（Google 官方帮助页已读）：顶部是 Playlists / Podcasts / Songs / Albums / Artists 分类 chips；内容是歌单列表，「Liked music（喜欢的音乐）」固定置顶；Downloads 在 Library → Downloads 里，可按歌单/歌曲/专辑过滤。
- 头像本身很小、只起账号切换作用，不做视觉主角；页面主角是列表行（封面小方图 + 标题 + 副标题），留白中等、字小、密度高。
- 颜色：黑底（或白底）+ 白字 + 红色只用在 Logo/播放键上，图标是 Google 式细线图标，统一但偏冷。
- 可借：**「喜欢的音乐置顶 + 分类 chips 只做筛选、不做区块」**。不可借：高密度列表、头像太小没存在感。
- 来源：Google YouTube Music 帮助《Customise your music and podcasts》（support.google.com，Library/下载/喜欢的音乐段落已读）。

### 7. Tidal — 个人页 / My Collection

- 同样分两层：**Profiles（个人主页）**是社交层，**My Collection（我的收藏）**是音乐库。Profiles（2022 年上线，9to5Google 已读）：新建时起一个可带空格/emoji 的名字，选哪些歌单公开，可随时转私密，他人可关注。
- My Collection（AudBite 教程 + Threads 2026-11-01 截图转述）：手机端点底部第 4 个图标即到，顶部是 Mixes & Radio / Playlists / Albums / Tracks / Videos / Artists 分类；截图里 Collection 页是歌单卡片（Palace In The Star、Upbeat）+ 底部迷你播放条。
- 视觉：纯黑底 + 白字 + 青色 HiFi 徽章（Spectr 的 TIDAL 设计蓝图亦记为纯黑底 + 青色点缀），方形封面平铺、网格感强、几乎没有圆角装饰。
- 可借：**方形封面网格 + 黑底留白**的气质（但本项目是浅色底 + 红色，所以只借「网格对齐、少装饰」，不借黑底青字）。
- 当前 iOS 版 Profiles 入口位置、Collection 页头像有无：**未验证**（Profiles 上线报道是 2022 年，近两年界面未见可靠描述）。
- 来源：9to5Google《Tidal rolls out new 'profiles'》（2022）；AudBite《How to Find My Collection on Tidal Quickly》；Spectr《TIDAL UI blueprint》；Threads 截图转述（2026-11-01）。

### 8. 设计参考（概念设计 + HIG）

**（a）Dribbble / Behance 音乐类个人页概念 — 只借构图，不借配色**

- Dribbble 上反复出现的一个标题就是「Music App – Profile App screen」（Dstudio 等作者，多次上榜），以及 Behance 的 MoodBeat（2025-12-23）：极简个人/设置页 + 亮色强调色 + 大字标题；FAEDED（Behance）用 Bento 格子把复杂数据收进干净小方块；Aura（Behance，2026-06-20）主打「心情 + 极简 + 情感化」。
- 共同点：概念稿都爱用「一张大卡片 + 一行大字 + 2–3 个小入口」，几乎没有一家是把 8 个统计卡片堆满屏的——这正是用户批评 fix6 的地方。概念稿的坑是配色太花（紫/粉/橙混用），本项目只取构图，颜色一律换成白底 + 黑字 + `#FA2D48`。
- 验证：只读到了作品标题/简介文字，**没有逐张打开原图核对**，具体某一稿的头像位置：**未验证**。来源：dribbble.com 搜索页（Music App – Profile App screen 多次出现）；behance.net：MoodBeat、FAEDED、Aura、Modern Music Mobile App UI Design（Zywra Studio）。

**（b）Apple HIG — 关于个人页/账号的建议**

- HIG 没有一页叫「个人页该长什么样」，相关的是《Managing accounts》：只在核心功能需要时才要求建账号；尽量延迟登录；用 Sign in with Apple / passkey，别自造登录；账号删除入口要清晰；别在系统级已登录时再放一个退出登录。
- 对 MineShowcase 的直接启示：**「我的」页不是账号管理页**——不要放登录/退出/删除账号；头像 + 名字只是身份锚点，不是功能。图标用 SF Symbols 就够了（HIG《Icons》：图标要极简、可一眼认出、整套粗细/大小一致、图标与相邻文字同字重）。
- 来源：developer.apple.com/design/human-interface-guidelines/（HIG 首页）；《Managing accounts》页（developer.apple.com/design/human-interface-guidelines/managing-accounts）；HIG《Icons》镜像（github.com/valentinllpz/apple-human-interface-guidelines）。

---

## 二、第 1 个已定设计：Apple Watch Grid View 蜂窝（Design 1，不参与下面 4 个的选片）

> 用户已定：第 1 个 IPA 固定是这个。只写怎么做、注意什么，不另给备选。

**主意一句话：** 整页就是一个可拖动的蜂窝图标阵，头像 + 名字只占顶部一小条，蜂窝是主角。

**页面结构：** 顶部：小圆头像（约 56pt）左 + 名字 + 一行小字（例如「收藏 128 首」），只占约 96pt 高；其余全部是蜂窝区，约 19 个六边形图标（歌单/歌手/功能入口），中央一个放最大（正在播放）。

**蜂窝 + 鱼眼怎么做（只讲原理，不贴可直接编译的代码）：**

- 排布：六边形用 axial/cube 坐标（q, r，满足 q + r + s = 0）算中心点；Kodeco《SwiftUI Animations by Tutorials》第 10 章就是拿这个复刻 Apple Watch 蜂窝，数学推导引自 Amit Patel 的六边形网格指南（redblobgames）。HexGrid（ksemianov）则是另一条路：用 SwiftUI `Layout` 协议（`sizeThatFits` + `placeSubviews`）+ offset 坐标（奇列下移半格）+ `Hexagon` Shape（flat-top，宽高比 `2 / √3`），把子视图 clip 成六边形——它只解决「排成蜂窝」，不解决「鱼眼缩放」，鱼眼要自己在外面加。
- 鱼眼缩放：每帧算每个图标中心到屏幕中心（或手指位置）的距离 `d`，缩放 `scale = 1 + (maxScale − 1) × falloff(d)`，`falloff` 用平滑衰减（例如 `max(0, 1 − d / radius)` 再平方一下，手感更像 watchOS）；中心图标最大约 1.35–1.5×，边缘保持 1.0×。只改 `scaleEffect`，**不改位置、不重排**——位置一动，布局系统每帧重算，必卡。
- WatchSpringboard-Prototype（lmmenge，Objective-C，2017 年，679 stars，演示视频 youtube.com/watch?v=UggYGThmFEo）是老原型：它证明的是「蜂窝 + 拖动 + 中心放大」这个交互本身成立，但它是 UIKit + Objective-C，不是 SwiftUI，不能直接搬；借它的交互感觉（拖动时中心平滑过渡、松手后轻微回弹），不借代码。
- `matchedGeometryEffect` 还是直接 `scale`？**直接 `scaleEffect`。** `matchedGeometryEffect` 是给「同一个元素在两个位置之间飞过去」用的（例如点封面放大进播放页），蜂窝里每个图标位置固定、只是大小随距离变，用它会多一套几何匹配的账要算，还容易在拖动中闪烁。缩放 + 透明度微调（边缘图标略淡）就够了。
- 真机顺滑要点（iPhone 17 / iOS 27，底线 26.0）：
1. 图标总数控制在约 19–25 个，超过就分页/只渲染可视区附近的；同时放大的图标限制在中心周围约 7 个（1 个中心 + 6 个邻居），其余一律 1.0×。
2. 缩放只在拖动/减速过程中算，手指停下后不要再每帧算；用 `withAnimation(.interactiveSpring)` 跟手，松手用 `.spring(response: 0.35)` 回正。
3. 图标内容用 SF Symbols + 纯色圆底（红 `#FA2D48` 只用在中心 1 个，其余用中性灰底 + 黑字），别每个图标放一张大图——图片解码 + 缩放同时做是卡顿主因；如需封面，只给中心图标用。
4. 拖动用一个 `DragGesture` 驱动整个蜂窝的 `offset`，不要给每个图标各挂一个手势；蜂窝超出屏幕的部分允许溢出，别用 `ScrollView` 套——ScrollView 会和手势抢，拖动会抖。
5. 先在真机上测：连续拖 10 秒看掉帧，点中心图标看误触率（蜂窝密，点中邻居是常见坑，命中区要比视觉大 4–6pt）。
- 避坑：别把蜂窝做满屏还再加统计卡片/选项列表——蜂窝本身就是全部内容；别用紫色/蓝色图标底，一律中性灰 + 仅中心红。
- 样例数据：名字「毛毛」，小字「收藏 128 首 · 歌单 6 个」；蜂窝中央：正在播放《晴天 — 周杰伦》；周围图标：我喜欢的音乐、最近播放、本地音乐、周杰伦、林俊杰、陈奕迅、五月天、孙燕姿、日推、跑步歌单、睡前歌单、粤语歌单等（共约 19 个，名字 2–4 字为宜）。

来源：github.com/lmmenge/WatchSpringboard-Prototype（README 原话：Prototype code for a view that shows icons in an Apple Watch-like homescreen layout）；ksemianov.github.io/articles/hexgrid/（全文已读，Layout 协议 + offset 坐标 + Hexagon Shape）；kodeco.com/books/swiftui-animations-by-tutorials（第 10 章，cube 坐标 + Amit Patel 指南）；stepinto.vision/labs/lab-067（HoneycombLayout 用 Layout 协议实现，WWDC 2025 空间布局思路）。

---

## 三、推荐的 4 个设计（给第 2–5 个 IPA 用）

> 每人只有一个清晰主意。每个设计 = 头像 + 名字 + 2–3 个区块，不许再加统计卡片、不许再加选项堆。

### Design 2 — 大封面头图式「今晚在听」

- **一句话主意：** 一张大封面就是整个「我的」页，头像只是贴在封面下沿的小圆。
- **页面结构：** 顶部：一张大封面图（约占屏幕上半部 45%，圆角 24pt，下沿微暗渐变）；封面左下角叠一个小圆头像 + 名字（白字）；封面下方只留 2 个区块：①「正在播放」一行（歌名 + 歌手 + 红色播放键）；②「我喜欢的音乐」3 首歌的极简列表（序号 + 歌名 + 歌手，无封面小图）。
- **参考了谁 / 借什么：** Apple Music iOS 26.4 的全屏专辑/歌单设计（封面铺满、列表底色随封面走，9to5Mac 2026-03-25）；YouTube Music 正在测试的大封面头图（封面占顶部约三分之一、播放键突出，Android Authority 2026-10-08 转述）。借「封面即背景、文字叠在图上」的手法。
- **避什么坑：** 封面别用高饱和撞色图抢走红色强调色；列表别超过 3 首，别加「查看全部」再展开一堆；别学 Apple Music 把订阅/设置塞进同一页。
- **样例数据：** 封面：《晴天 — 周杰伦》专辑封面；名字「毛毛」；正在播放「晴天 — 周杰伦」；我喜欢的音乐：「晴天 — 周杰伦」「江南 — 林俊杰」「孤勇者 — 陈奕迅」；小字只写「收藏 128 首」。

### Design 3 — 极简列表式「账号风」

- **一句话主意：** 像 iOS 设置 / Apple Account 那样，一组一组的圆角列表，什么都不装饰。
- **页面结构：** 顶部：一行身份行——左圆头像（约 64pt），右名字（17pt 加粗）+ 一行小字（「收藏 128 首 · 歌单 6 个」），下方一条细分割线；其余只留 2 组列表：①「我的音乐」组 3 行：我喜欢的音乐 / 最近播放 / 本地音乐（每行左 SF Symbols 红色小图标 + 文字 + 右 chevron + 右侧小灰数字）；②「设置」组 2 行：外观 / 关于（同一样式，图标灰色）。
- **参考了谁 / 借什么：** Apple Music iOS 26.4 新版 Apple Account 页（分组归类、圆角白底行、大留白，9to5Mac 2026-04-17）；Apple HIG《Managing accounts》+《Icons》（图标极简、整套粗细一致、图标与文字同字重）。
- **避什么坑：** 组别别超过 2 组、行数别超过 5 行；图标别用彩色实心大图标（QQ/酷狗式图标阵是反面教材），只用 SF Symbols 细线 + 仅在第一组用红色；别加头像背景图、别加会员横幅。
- **样例数据：** 名字「毛毛」；我喜欢的音乐（128 首）、最近播放（37 首）、本地音乐（46 首）；外观「浅色」、关于「Ema · v0.3.6」——写死样例即可，不用真读版本号。

### Design 4 — 卡片式「一张大卡 + 一行小卡」

- **一句话主意：** 一张大卡片是主角，下面只跟一行小卡片，像 Spotify 的卡片主页去掉社交数字。
- **页面结构：** 顶部：左大名字（28pt 加粗）+ 右小圆头像（约 48pt），名字下只写一行小字「收藏 128 首」；中部：一张大圆角卡片（我喜欢的音乐，封面拼图 + 歌名 + 红色播放键，占宽 90%）；底部：一行 2 张小卡片（最近播放 / 我的歌单，每张一张封面 + 2 行字），到此结束，不再往下滚出更多卡。
- **参考了谁 / 借什么：** Spotify 2023 年测试的卡片式 Profile（名字左大、头像右小、歌单与 Top 艺人做成圆角卡片，Android Central / TechTimes 转述）；Tidal My Collection 的方形封面卡片感（封面是主角、文字极少）。借「卡片圆角 + 封面主角」，不借 Spotify 的关注/粉丝数字。
- **避什么坑：** 卡片别超过 3 张（1 大 + 2 小）；别加「查看更多卡片」这种再展开的口子（Spotify 原版有，MineShowcase 不要）；两张小卡片别再各带一个小列表。
- **样例数据：** 名字「毛毛」；大卡片：我喜欢的音乐（128 首），封面拼图用《晴天》《江南》《孤勇者》《稻香》四张；小卡片：最近播放《夜曲 — 周杰伦》、我的歌单「跑步歌单 · 24 首」。

### Design 5 — 照片墙式「封面墙」

- **一句话主意：** 没有列表，只有一面 2 列 × 3 行的封面墙，头像 + 名字缩成顶上一小条。
- **页面结构：** 顶部：居中小圆头像（约 72pt）+ 名字居中 + 一行小字（「歌单 6 个」），只占约 140pt 高；其余：一面 2 列 × 3 行的封面墙（每张方形封面 + 封面下一行小字歌单名），6 张封面就是全部内容，点一张即进该歌单；页底不再有任何区块。
- **参考了谁 / 借什么：** 网易云音乐新版「我的」页的歌单区（创建/收藏歌单两列并排、封面 + 首数，新浪改版文）；Tidal 网页版 My Collection 的艺人/专辑网格（8 张图两行平铺，Facebook 截图转述）；Behance FAEDED 的 Bento 格子思路（复杂内容收进干净小方块）。借「网格对齐、少装饰」。
- **避什么坑：** 墙别超过 6 张，别加第 7 张「新建歌单」占位格（会破坏墙的完整感）；封面下只写歌单名，别再写首数 + 播放量两行小字；别加横滑的「最近播放」行——墙本身已是全部。
- **样例数据：** 名字「毛毛」；6 张封面：「我喜欢的音乐 · 128 首」「跑步歌单 · 24 首」「睡前轻音乐 · 18 首」「粤语精选 · 32 首」「周杰伦精选 · 21 首」「雨天歌单 · 15 首」。

---

## 四、通用落地规则（4 个设计共用，写给实现时对照）

1. 底色：浅色底（systemBackground / 白），深色模式跟随系统，不手写一套深色配色；强调色全 App 只用 `#FA2D48`，不用紫/蓝/绿。
2. 图标：全部用 SF Symbols，同一页内同一字重、同一尺寸档；红色只用在 1–2 个主操作上（播放键 / 第一组图标），其余用系统灰/黑。
3. 字体：名字 20–28pt 加粗，正文 17pt，辅助小字 13–14pt 灰色；一页不超过 3 种字号档。
4. 留白：区块之间 24pt，页边 20pt；宁可下面留空，也不多加一个区块。
5. 样例数据一律用中文歌名/歌手名，数字取「收藏 128 首、歌单 6 个、最近播放 37 首」这个量级，别写「收藏 12847 首」这种不真实的数。
6. 每个 IPA 只做一页静态「我的」页 + 点封面/行可进一个极简二级页（歌单内 3–5 首歌即可），不做登录、不做同步、不做统计。

---

## 五、信息来源清单（按出现顺序）

- Apple Music iOS 26 / 26.4 Account：https://9to5mac.com/2026/04/17/ios-26-4-revamps-apple-account-pages-inside-apps-with-new-design/ ；https://9to5mac.com/2026/03/25/apple-music-in-ios-26-4-has-new-design-for-albums-playlists-and-more/ ；https://forums.appleinsider.com/discussion/240889/apple-music-ios-26-vs-ios-18-automix-liquid-glass-and-lyrics-in-your-language
- Spotify Profile：https://support.spotify.com/ph-en/article/spotify-profile/?plain ；https://www.androidcentral.com/apps-software/spotify-tests-card-like-user-profiles ；https://www.techtimes.com/articles/289710/20230329/look-spotify-adds-interesting-card-style-layout-user-profiles.htm ；https://www.androidpolice.com/spotify-profile-page-ui-revamp/
- 网易云音乐：https://k.sina.cn/article_1823348853_6cae187502001cnst.html ；https://news.mydrivers.com/1/666/666013.htm ；https://www.threads.com/@_.ysw11/post/DfxOGSwI3As （截图转述）
- QQ 音乐：https://www.woshipm.com/ucd/3443955.html ；https://y.qq.com/jzt/b5cd580a45716206/index.html ；https://www.henanjinrong.com/bkjy/202611/933384.html
- 酷狗音乐：https://www.kafan.cn/edu/90101492.html ；https://www.sanguogame.com.cn/app/253429.html ；https://www.eidcenter.com/case-details/case-detail26/
- YouTube Music：https://support.google.com/youtubemusic/answer/6313542?hl=en_ZA ；https://macmyths.com/youtube-music-tests-larger-album-art-headers-and-a-new-playlist-layout/
- Tidal：https://9to5google.com/2022/11/02/tidal-new-profiles-playlist-sharing/ ；https://www.audbite.com/tidal-music/find-my-collection-on-tidal.html ；https://www.spectr.to/gallery/tidal ；https://www.threads.com/@stainedkarat/post/DfM_e1PmVl1 （截图转述）
- Dribbble / Behance：https://dribbble.com/shots?color=68697f&page=2 （Music App – Profile App screen）；https://www.behance.net/gallery/240961403/MoodBeat-Mood-Based-Music-App-UI-Design ；https://www.behance.net/gallery/244501821/FAEDED-Modern-Music-Streaming-UIUX ；https://www.behance.net/gallery/251433777/Aura-music-mobile-app
- Apple HIG：https://developer.apple.com/design/human-interface-guidelines/ ；https://developer.apple.com/design/human-interface-guidelines/managing-accounts ；https://github.com/valentinllpz/apple-human-interface-guidelines/blob/HEAD/references/icons.md
- 蜂窝网格：https://github.com/lmmenge/WatchSpringboard-Prototype ；https://ksemianov.github.io/articles/hexgrid/ ；https://github.com/ksemianov/HexGrid ；https://www.kodeco.com/books/swiftui-animations-by-tutorials/v1.0/chapters/10-recreating-a-real-world-animation ；https://stepinto.vision/labs/lab-067-exploring-custom-layouts-in-swiftui/

## 六、未验证清单（实现前如需确认，先真机看一眼再定）

- QQ 音乐、酷狗音乐当前版（2025–2026）的「我的」页头像位置、区块数、留白：未验证。
- Spotify 卡片式 Profile 是否已全量上线：未验证（2023 年只是测试）。
- Tidal Profiles 在当前 iOS 版里的入口位置、Collection 页有无头像：未验证。
- 任意一家头像的精确 pt 尺寸、行间距、圆角值：本报告一律未给，上面出现的所有 pt 数都是建议值，不是实测值。
- Dribbble/Behance 某一稿的具体头像位置：未验证（只读了标题/简介）。
