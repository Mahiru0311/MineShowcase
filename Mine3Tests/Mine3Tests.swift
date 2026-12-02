import XCTest
@testable import Mine3
import SwiftUI

/// Mine 3 账号风：布局测试（纯逻辑 + 视图实例化，不渲染、不联网）。
final class Mine3Tests: XCTestCase {

    func testMusicGroupHasThreeRows() {
        XCTAssertEqual(AccountData.musicRows.count, 3)
    }

    func testSettingsGroupHasTwoRows() {
        XCTAssertEqual(AccountData.settingsRows.count, 2)
    }

    func testTotalRowsDoNotExceedFive() {
        XCTAssertEqual(AccountData.musicRows.count + AccountData.settingsRows.count, 5)
    }

    func testMusicRowNamesAndCounts() {
        XCTAssertEqual(AccountData.musicRows.map(\.name),
                       ["我喜欢的音乐", "最近播放", "本地音乐"])
        XCTAssertEqual(AccountData.musicRows.map(\.trailing),
                       ["128 首", "37 首", "46 首"])
    }

    func testAccountViewInstantiates() {
        XCTAssertNotNil(AccountView().body)
    }

    func testPlaylistDetailInstantiates() {
        XCTAssertNotNil(PlaylistDetailView(playlist: SampleData.recent).body)
    }
}
