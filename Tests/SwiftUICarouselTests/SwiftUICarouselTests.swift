//
//  SwiftUICarouselTests.swift
//  SwiftUICarousel
//
//  Created by Ferdous Mahmud Akash on 2026-01-14.
//  Copyright © 2026 Ferdous Mahmud Akash. All rights reserved.
//
//  Licensed under the MIT License (the "License");
//  you may not use this file except in compliance with the License.
//  You may obtain a copy of the License at
//
//      https://opensource.org/licenses/MIT
//
//  Unless required by applicable law or agreed to in writing, software
//  distributed under the License is distributed on an "AS IS" BASIS,
//  WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
//  See the License for the specific language governing permissions and
//  limitations under the License.
//

import XCTest
@testable import SwiftUICarousel

@available(iOS 15.0, macOS 12.0, tvOS 15.0, *)
final class SwiftUICarouselTests: XCTestCase {
    
    // MARK: - AutoScroll Tests
    
    func testAutoScrollInactive() {
        let autoScroll = SwiftUICarouselAutoScroll.inactive
        XCTAssertEqual(autoScroll, .inactive)
    }
    
    func testAutoScrollActive() {
        let autoScroll = SwiftUICarouselAutoScroll.active(3.0)
        XCTAssertEqual(autoScroll, .active(3.0))
    }
    
    // MARK: - ViewModel Tests
    
    func testViewModelInitialization() {
        let items = [
            TestItem(id: 0, name: "One"),
            TestItem(id: 1, name: "Two"),
            TestItem(id: 2, name: "Three")
        ]
        
        let viewModel = SwiftUICarouselViewModel(
            items,
            id: \.id,
            index: .constant(0),
            spacing: 10,
            headspace: 10,
            sidesScaling: 0.8,
            isWrap: false,
            autoScroll: .inactive,
            canMove: true
        )
        
        XCTAssertEqual(viewModel.currentIndex, 0)
        XCTAssertEqual(viewModel.spacing, 10)
        XCTAssertEqual(viewModel.headspace, 10)
        XCTAssertEqual(viewModel.sidesScaling, 0.8)
        XCTAssertFalse(viewModel.isWrap)
        XCTAssertTrue(viewModel.canMove)
    }
    
    func testMoveToNext() {
        let items = [
            TestItem(id: 0, name: "One"),
            TestItem(id: 1, name: "Two"),
            TestItem(id: 2, name: "Three")
        ]
        
        let viewModel = SwiftUICarouselViewModel(
            items,
            id: \.id,
            index: .constant(0),
            spacing: 10,
            headspace: 10,
            sidesScaling: 0.8,
            isWrap: false,
            autoScroll: .inactive,
            canMove: true
        )
        
        viewModel.moveToNext()
        
        let expectation = XCTestExpectation(description: "Index changes to 1")
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
            XCTAssertEqual(viewModel.currentIndex, 1)
            expectation.fulfill()
        }
        
        wait(for: [expectation], timeout: 1.0)
    }
    
    func testMoveToPrevious() {
        let items = [
            TestItem(id: 0, name: "One"),
            TestItem(id: 1, name: "Two"),
            TestItem(id: 2, name: "Three")
        ]
        
        let viewModel = SwiftUICarouselViewModel(
            items,
            id: \.id,
            index: .constant(1),
            spacing: 10,
            headspace: 10,
            sidesScaling: 0.8,
            isWrap: false,
            autoScroll: .inactive,
            canMove: true
        )
        
        viewModel.moveToPrevious()
        
        let expectation = XCTestExpectation(description: "Index changes to 0")
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
            XCTAssertEqual(viewModel.currentIndex, 0)
            expectation.fulfill()
        }
        
        wait(for: [expectation], timeout: 1.0)
    }
    
    func testWrapAround() {
        let items = [
            TestItem(id: 0, name: "One"),
            TestItem(id: 1, name: "Two"),
            TestItem(id: 2, name: "Three")
        ]
        
        let viewModel = SwiftUICarouselViewModel(
            items,
            id: \.id,
            index: .constant(2),
            spacing: 10,
            headspace: 10,
            sidesScaling: 0.8,
            isWrap: true,
            autoScroll: .inactive,
            canMove: true
        )
        
        viewModel.moveToNext()
        
        let expectation = XCTestExpectation(description: "Index wraps to 0")
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
            XCTAssertEqual(viewModel.currentIndex, 0)
            expectation.fulfill()
        }
        
        wait(for: [expectation], timeout: 1.0)
    }
    
    func testCannotMoveWhenDisabled() {
        let items = [
            TestItem(id: 0, name: "One"),
            TestItem(id: 1, name: "Two")
        ]
        
        let viewModel = SwiftUICarouselViewModel(
            items,
            id: \.id,
            index: .constant(0),
            spacing: 10,
            headspace: 10,
            sidesScaling: 0.8,
            isWrap: false,
            autoScroll: .inactive,
            canMove: false
        )
        
        viewModel.moveToNext()
        
        let expectation = XCTestExpectation(description: "Index remains 0")
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
            XCTAssertEqual(viewModel.currentIndex, 0)
            expectation.fulfill()
        }
        
        wait(for: [expectation], timeout: 1.0)
    }
}

// MARK: - Test Helpers

struct TestItem: Identifiable, Hashable {
    let id: Int
    let name: String
}

