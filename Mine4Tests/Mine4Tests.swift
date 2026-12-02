import XCTest
@testable import Mine4
import SwiftUI

/// Mine 4 卡片：布局测试（纯逻辑 + 视图实例化，不渲染、不联网）。
final class Mine4Tests: XCTestCase {

    func testCardCountIsThree() {
        // 1 张大卡 + 2 张小卡，不多不少。
        XCTAssertEqual(CardsData.cardCount, 3)
    }

    func testBigCardCollageHasFourGlyphs() {
        XCTAssertEqual(CardsData.bigCollageGlyphs, ["晴", "江", "孤", "稻"])
    }

    func testBigCardIsLikedMusic() {
        XCTAssertEqual(CardsData.bigPlaylist.name, "我喜欢的音乐")
        XCTAssertEqual(CardsData.bigPlaylist.countText, "128 首")
    }

    func testSmallCardsAreRecentAndPlaylists() {
        XCTAssertEqual(CardsData.smallRecent.name, "最近播放")
        XCTAssertEqual(CardsData.smallPlaylists.name, "跑步歌单")
        XCTAssertEqual(CardsData.smallPlaylists.countText, "24 首")
    }

    func testCardsViewInstantiates() {
        XCTAssertNotNil(CardsView().body)
    }

    func testPlaylistDetailInstantiates() {
        XCTAssertNotNil(PlaylistDetailView(playlist: SampleData.liked).body)
    }
}
