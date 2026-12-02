import XCTest
@testable import Mine5
import SwiftUI

/// Mine 5 封面墙：布局测试（纯逻辑 + 视图实例化，不渲染、不联网）。
final class Mine5Tests: XCTestCase {

    func testWallHasExactlySixCovers() {
        XCTAssertEqual(SampleData.wallPlaylists.count, 6)
    }

    func testWallPlaylistNames() {
        XCTAssertEqual(SampleData.wallPlaylists.map(\.name),
                       ["我喜欢的音乐", "跑步歌单", "睡前轻音乐",
                        "粤语精选", "周杰伦精选", "雨天歌单"])
    }

    func testWallHasNoSeventhPlaceholder() {
        // 墙别超 6 张，别加第 7 张「新建歌单」占位格。
        XCTAssertFalse(SampleData.wallPlaylists.contains { $0.name.contains("新建") })
    }

    func testWallViewInstantiates() {
        XCTAssertNotNil(WallView().body)
    }

    func testPlaylistDetailInstantiates() {
        XCTAssertNotNil(PlaylistDetailView(playlist: SampleData.wallPlaylists[0]).body)
    }
}
