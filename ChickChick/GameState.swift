import SwiftUI
import Combine

enum Stage: Int, CaseIterable {
    case egg = 0, chick, teen, adult

    var name: String {
        switch self {
        case .egg:   return "Yumurta"
        case .chick: return "Civciv"
        case .teen:  return "Genç Tavuk"
        case .adult: return "ChickChick"
        }
    }

    // Bir sonraki aşamaya geçmek için gereken eşikler
    var requiredFood: Int    { [0: 10, 1: 20, 2: 30, 3: 999][rawValue]! }
    var requiredLove: Int    { [0: 10, 1: 20, 2: 30, 3: 999][rawValue]! }
    var requiredMinutes: Int { [0: 2,  1: 5,  2: 10, 3: 999][rawValue]! }
}

struct ChickenOutfit {
    var hat: String? = nil
    var accessory: String? = nil
}

class GameState: ObservableObject {
    @Published var stage: Stage = .egg
    @Published var hunger: Int = 0      // 0–100, düşük = aç
    @Published var happiness: Int = 50  // 0–100
    @Published var isNeedingAttention: Bool = false
    @Published var showHearts: Bool = false
    @Published var isWiggling: Bool = false
    @Published var isBouncing: Bool = false

    @Published var chickenColor: ChickenColor = .yellow
    @Published var outfit: ChickenOutfit = ChickenOutfit()

    // İlerleme sayaçları
    @Published var foodEaten: Int = 0
    @Published var loveGiven: Int = 0
    @Published var minutesPassed: Int = 0

    private var timer: AnyCancellable?
    private var idleTimer: AnyCancellable?
    private var lastInteraction: Date = Date()

    init() {
        startTimers()
    }

    // MARK: - Etkileşimler

    func feed() {
        guard stage != .egg else { return }
        hunger = min(100, hunger + 20)
        foodEaten += 1
        checkLevelUp()
        resetIdle()
    }

    func pet() {
        happiness = min(100, happiness + 15)
        loveGiven += 1
        showHearts = true
        checkLevelUp()
        resetIdle()
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            self.showHearts = false
        }
    }

    func tapHead() {
        isWiggling = true
        resetIdle()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.isWiggling = false
        }
    }

    func tapBelly() {
        isBouncing = true
        resetIdle()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
            self.isBouncing = false
        }
    }

    // MARK: - Zamanlayıcılar

    private func startTimers() {
        // Her dakika oyun saatini ilerlet
        timer = Timer.publish(every: 60, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                self?.tickMinute()
            }

        // Her 5 saniyede idle kontrolü
        idleTimer = Timer.publish(every: 5, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                self?.checkIdle()
            }
    }

    private func tickMinute() {
        minutesPassed += 1
        hunger = max(0, hunger - 5)
        happiness = max(0, happiness - 3)
        checkLevelUp()
    }

    private func checkIdle() {
        let idle = Date().timeIntervalSince(lastInteraction)
        isNeedingAttention = idle > 30 // 30 saniye dokunulmazsa üzülsün
    }

    private func resetIdle() {
        lastInteraction = Date()
        isNeedingAttention = false
    }

    // MARK: - Seviye atlama

    private func checkLevelUp() {
        guard stage.rawValue < Stage.adult.rawValue else { return }
        let s = stage
        if foodEaten >= s.requiredFood &&
           loveGiven >= s.requiredLove &&
           minutesPassed >= s.requiredMinutes {
            levelUp()
        }
    }

    private func levelUp() {
        guard let next = Stage(rawValue: stage.rawValue + 1) else { return }
        stage = next
        foodEaten = 0
        loveGiven = 0
        minutesPassed = 0
    }
}
