//
//  SwiftUICarouselViewModel.swift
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

import SwiftUI
import Combine

// MARK: - View Model

@available(iOS 15.0, macOS 12.0, tvOS 15.0, *)
@MainActor
public class SwiftUICarouselViewModel<Data, ID>: ObservableObject where Data: RandomAccessCollection, ID: Hashable {
    
    @Published var currentIndex: Int
    
    let data: Data
    let id: KeyPath<Data.Element, ID>
    let spacing: CGFloat
    let headspace: CGFloat
    let sidesScaling: CGFloat
    let isWrap: Bool
    let autoScroll: SwiftUICarouselAutoScroll
    let canMove: Bool
    
    private var indexBinding: Binding<Int>
    private var cancellables = Set<AnyCancellable>()
    nonisolated(unsafe) private var timer: Timer?
    
    /// Counting of time - work when `isTimerActive` is true
    /// Toggles the active subview and resets if the count reaches the duration
    private var timing: TimeInterval = 0
    
    /// Define listen to the timer
    /// Ignores timer while user is interacting, and listens again after interaction ends
    private var isTimerActive = true
    
    init(
        _ data: Data,
        id: KeyPath<Data.Element, ID>,
        index: Binding<Int>,
        spacing: CGFloat,
        headspace: CGFloat,
        sidesScaling: CGFloat,
        isWrap: Bool,
        autoScroll: SwiftUICarouselAutoScroll,
        canMove: Bool
    ) {
        self.data = data
        self.id = id
        self.indexBinding = index
        self.currentIndex = index.wrappedValue
        self.spacing = spacing
        self.headspace = headspace
        self.sidesScaling = sidesScaling
        self.isWrap = isWrap
        self.autoScroll = autoScroll
        self.canMove = canMove
        
        setupAutoScroll()
        
        // Sync currentIndex with binding (deferred to avoid state modification during view update)
        $currentIndex
            .sink { [weak self] newIndex in
                Task { @MainActor in
                    self?.indexBinding.wrappedValue = newIndex
                }
            }
            .store(in: &cancellables)
    }
    
    convenience init(
        _ data: Data,
        index: Binding<Int>,
        spacing: CGFloat,
        headspace: CGFloat,
        sidesScaling: CGFloat,
        isWrap: Bool,
        autoScroll: SwiftUICarouselAutoScroll,
        canMove: Bool
    ) where Data.Element: Identifiable, ID == Data.Element.ID {
        self.init(data, id: \.id, index: index, spacing: spacing, headspace: headspace, sidesScaling: sidesScaling, isWrap: isWrap, autoScroll: autoScroll, canMove: canMove)
    }
    
    private func setupAutoScroll() {
        guard case .active(let interval) = autoScroll, interval > 0 else { return }
        
        // Use 1-second timer like ACarousel for better control
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            DispatchQueue.main.async {
                guard let self = self else { return }
                self.receiveTimer()
            }
        }
    }
    
    /// Timer tick handler - increments timing and moves to next when interval reached
    private func receiveTimer() {
        // Ignore timer when inactive (e.g., during user interaction)
        guard isTimerActive else { return }
        
        // Get the scroll interval
        guard case .active(let interval) = autoScroll else { return }
        
        // Increment timing
        timing += 1
        
        // Check if we've reached the interval
        if timing >= interval {
            moveToNext()
            resetTiming()
        }
    }
    
    func moveToNext() {
        guard canMove else { return }
        let count = data.count
        guard count > 0 else { return }
        
        if currentIndex < count - 1 {
            // Normal forward animation
            withAnimation(.easeInOut(duration: 0.5)) {
                currentIndex += 1
            }
        } else if isWrap {
            // Jump to first without animation for infinity effect
            // This prevents the reverse (leading to trailing) animation
            currentIndex = 0
        }
    }
    
    func moveToPrevious() {
        guard canMove else { return }
        let count = data.count
        guard count > 0 else { return }
        
        if currentIndex > 0 {
            // Normal backward animation
            withAnimation(.easeInOut(duration: 0.5)) {
                currentIndex -= 1
            }
        } else if isWrap {
            // Jump to last without animation for infinity effect
            currentIndex = count - 1
        }
    }
    
    func handleManualIndexChange(to newValue: Int) {
        // This method is called when user manually swipes
        // Pause timer and reset timing to prevent immediate auto-scroll
        isTimerActive = false
        
        // Update binding to reflect the manual change (deferred to avoid state modification during view update)
        Task { @MainActor [weak self] in
            self?.indexBinding.wrappedValue = newValue
        }
        
        // Reset timing and reactivate timer after a brief delay
        // This gives user time to continue interacting if needed
        resetTiming()
        
        Task { [weak self] in
            try? await Task.sleep(nanoseconds: 500_000_000) // 0.5 seconds
            self?.isTimerActive = true
        }
    }
    
    /// Reset the timing counter
    private func resetTiming() {
        timing = 0
    }
    
    /// Set timer active state (can be called externally if needed)
    public func setTimerActive(_ active: Bool) {
        isTimerActive = active
        if active {
            resetTiming()
        }
    }
    
    deinit {
        timer?.invalidate()
    }
}
