import XCTest
@testable import Mine1
import SwiftUI
import UIKit

/// Mine 1 蜂窝：布局测试（纯逻辑 + 视图实例化，不渲染、不联网）。
final class Mine1Tests: XCTestCase {

    func testHoneycombHasNineteenCells() {
        XCTAssertEqual(HoneycombData.items.count, 19)
    }

    func testHoneycombHasExactlyOneCenterCell() {
        let centers = HoneycombData.items.filter(\.isCenter)
        XCTAssertEqual(centers.count, 1)
        XCTAssertEqual(centers.first?.title, "晴天")
        XCTAssertEqual(centers.first?.playlist.name, "我喜欢的音乐")
    }

    func testHoneycombRowsAreThreeFourFiveFourThree() {
        let counts = Dictionary(grouping: HoneycombData.items, by: \.row)
            .mapValues(\.count)
        XCTAssertEqual(counts[0], 3)
        XCTAssertEqual(counts[1], 4)
        XCTAssertEqual(counts[2], 5)
        XCTAssertEqual(counts[3], 4)
        XCTAssertEqual(counts[4], 3)
    }

    func testHoneycombTitlesAreNonEmptyAndUnique() {
        let titles = HoneycombData.items.map(\.title)
        XCTAssertTrue(titles.allSatisfy { !$0.isEmpty })
        XCTAssertEqual(Set(titles).count, titles.count)
    }

    func testAccentColorIsOnlyRedFA2D48() {
        let uiColor = UIColor(Theme.accent)
        var red: CGFloat = 0, green: CGFloat = 0, blue: CGFloat = 0, alpha: CGFloat = 0
        uiColor.getRed(&red, green: &green, blue: &blue, alpha: &alpha)
        XCTAssertEqual(red, 250 / 255, accuracy: 0.01)
        XCTAssertEqual(green, 45 / 255, accuracy: 0.01)
        XCTAssertEqual(blue, 72 / 255, accuracy: 0.01)
    }

    func testHoneycombViewInstantiates() {
        XCTAssertNotNil(HoneycombView().body)
    }

    func testCenterCellInstantiates() {
        guard let center = HoneycombData.centerItem else {
            return XCTFail("no center cell")
        }
        let cell = HoneycombCell(item: center, center: .zero) { _ in }
        XCTAssertNotNil(cell.body)
    }
}
