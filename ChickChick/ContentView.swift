import SwiftUI

struct ContentView: View {
    @StateObject private var game = GameState()

    var body: some View {
        ZStack {
            // Arka plan
            LinearGradient(
                colors: [Color(hex: "#87CEEB"), Color(hex: "#8BC34A")],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            // Zemin bandı
            VStack {
                Spacer()
                RoundedRectangle(cornerRadius: 0)
                    .fill(Color(hex: "#6AAF30"))
                    .frame(height: 120)
            }
            .ignoresSafeArea()

            // Sol üst: Yaş göstergesi
            VStack {
                HStack {
                    AgeIndicatorView(stage: game.stage)
                        .padding(.leading, 20)
                        .padding(.top, 20)
                    Spacer()
                }
                Spacer()
            }

            // Merkez: Karakter
            VStack {
                Spacer()

                ZStack {
                    CharacterView(game: game)

                    // Kalpler
                    if game.showHearts {
                        HeartsOverlay()
                    }
                }
                .offset(y: game.isBouncing ? -30 : 0)
                .rotationEffect(game.isWiggling ? .degrees(8) : .degrees(0))
                .animation(.spring(response: 0.3, dampingFraction: 0.4), value: game.isBouncing)
                .animation(.easeInOut(duration: 0.1).repeatCount(4, autoreverses: true), value: game.isWiggling)

                Spacer()
                Spacer()
            }

            // Alt: Butonlar
            VStack {
                Spacer()
                ActionButtonsView(game: game)
                    .padding(.bottom, 40)
            }
        }
    }
}

// MARK: - Yaş Göstergesi

struct AgeIndicatorView: View {
    let stage: Stage

    var body: some View {
        ZStack {
            Circle()
                .fill(Color.white.opacity(0.85))
                .frame(width: 72, height: 72)
                .shadow(radius: 4)

            Circle()
                .stroke(stageColor, lineWidth: 4)
                .frame(width: 72, height: 72)

            VStack(spacing: 1) {
                Text("YAŞ")
                    .font(.system(size: 10, weight: .bold))
                    .foregroundColor(.gray)
                Text("\(stage.rawValue + 1)")
                    .font(.system(size: 22, weight: .black))
                    .foregroundColor(stageColor)
                Text(stage.name)
                    .font(.system(size: 7, weight: .semibold))
                    .foregroundColor(.gray)
                    .lineLimit(1)
                    .minimumScaleFactor(0.5)
            }
        }
    }

    private var stageColor: Color {
        switch stage {
        case .egg:   return Color(hex: "#E0D000")
        case .chick: return Color(hex: "#F5A800")
        case .teen:  return Color(hex: "#FF6B00")
        case .adult: return Color(hex: "#E83030")
        }
    }
}

// MARK: - Karakter Seçici

struct CharacterView: View {
    @ObservedObject var game: GameState

    var body: some View {
        switch game.stage {
        case .egg:
            EggView(cracked: game.loveGiven > 3)
                .onTapGesture { game.pet() }
        case .chick:
            ChickView(isSad: game.isNeedingAttention, color: game.chickenColor)
                .gesture(
                    DragGesture(minimumDistance: 0)
                        .onEnded { val in
                            if val.location.y < 60 { game.tapHead() }
                            else if val.location.y > 100 { game.tapBelly() }
                            else { game.pet() }
                        }
                )
        case .teen:
            TeenChickenView(isSad: game.isNeedingAttention, color: game.chickenColor)
                .gesture(
                    DragGesture(minimumDistance: 0)
                        .onEnded { val in
                            if val.location.y < 70 { game.tapHead() }
                            else if val.location.y > 120 { game.tapBelly() }
                            else { game.pet() }
                        }
                )
        case .adult:
            AdultChickenView(isSad: game.isNeedingAttention, color: game.chickenColor)
                .gesture(
                    DragGesture(minimumDistance: 0)
                        .onEnded { val in
                            if val.location.y < 80 { game.tapHead() }
                            else if val.location.y > 140 { game.tapBelly() }
                            else { game.pet() }
                        }
                )
        }
    }
}

// MARK: - Kalpler

struct HeartsOverlay: View {
    @State private var opacity: Double = 1
    @State private var offsetY: CGFloat = 0

    var body: some View {
        HStack(spacing: 8) {
            ForEach(0..<3, id: \.self) { i in
                Text("❤️")
                    .font(.system(size: 28))
                    .offset(y: offsetY - CGFloat(i * 10))
                    .opacity(opacity)
            }
        }
        .offset(y: -100)
        .onAppear {
            withAnimation(.easeOut(duration: 1.2)) {
                offsetY = -40
                opacity = 0
            }
        }
    }
}

// MARK: - Butonlar

struct ActionButtonsView: View {
    @ObservedObject var game: GameState

    var body: some View {
        HStack(spacing: 30) {
            ActionButton(icon: "🍗", label: "Besle") {
                game.feed()
            }
            .disabled(game.stage == .egg)

            ActionButton(icon: "🤗", label: "Sev") {
                game.pet()
            }
        }
    }
}

struct ActionButton: View {
    let icon: String
    let label: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 4) {
                Text(icon)
                    .font(.system(size: 36))
                Text(label)
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundColor(.white)
            }
            .frame(width: 90, height: 80)
            .background(Color.white.opacity(0.25))
            .cornerRadius(20)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

#Preview {
    ContentView()
}
