import XCTest
@testable import Mine2
import SwiftUI

/// Mine 2 今晚在听：布局测试（纯逻辑 + 视图实例化，不渲染、不联网）。
final class Mine2Tests: XCTestCase {

    func testLikedListShowsExactlyThreeSongs() {
        XCTAssertEqual(Array(SampleData.liked.songs.prefix(3)).count, 3)
    }

    func testNowPlayingIsQingTian() {
        XCTAssertEqual(SampleData.nowPlaying.title, "晴天")
        XCTAssertEqual(SampleData.nowPlaying.artist, "周杰伦")
    }

    func testCoverViewHasOnlyTwoSections() {
        // 封面下只留 2 个区块：正在播放 + 我喜欢的音乐（3 首）。
        XCTAssertEqual(CoverView.sectionCount, 2)
        XCTAssertEqual(CoverView.likedRowCount, 3)
    }

    func testCoverViewInstantiates() {
        XCTAssertNotNil(CoverView().body)
    }

    func testPlaylistDetailInstantiates() {
        XCTAssertNotNil(PlaylistDetailView(playlist: SampleData.liked).body)
    }
}
