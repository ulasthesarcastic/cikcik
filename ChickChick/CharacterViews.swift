import SwiftUI

// MARK: - Renk Paleti

enum ChickenColor: String, CaseIterable {
    case yellow, white, red, orange

    var body: Color {
        switch self {
        case .yellow: return Color(hex: "#F5C842")
        case .white:  return Color(hex: "#F0EDE0")
        case .red:    return Color(hex: "#D94040")
        case .orange: return Color(hex: "#E87820")
        }
    }

    var bodyDark: Color {
        switch self {
        case .yellow: return Color(hex: "#D4A820")
        case .white:  return Color(hex: "#C8C4B0")
        case .red:    return Color(hex: "#A82828")
        case .orange: return Color(hex: "#C05010")
        }
    }

    var belly: Color {
        switch self {
        case .yellow: return Color(hex: "#FDE88A")
        case .white:  return Color(hex: "#FFFFFF")
        case .red:    return Color(hex: "#E87070")
        case .orange: return Color(hex: "#F4A860")
        }
    }

    var label: String {
        switch self {
        case .yellow: return "Sarı"
        case .white:  return "Beyaz"
        case .red:    return "Kırmızı"
        case .orange: return "Turuncu"
        }
    }
}

// MARK: - Yumurta

struct EggView: View {
    var cracked: Bool = false

    var body: some View {
        ZStack {
            // Yumurta
            Ellipse()
                .fill(Color(hex: "#FFFDE7"))
                .frame(width: 120, height: 150)
            Ellipse()
                .stroke(Color(hex: "#D4C850"), lineWidth: 3)
                .frame(width: 120, height: 150)

            // Noktalı desen
            ForEach(0..<4) { i in
                Ellipse()
                    .fill(Color(hex: "#EDE8A0").opacity(0.5))
                    .frame(width: 18, height: 12)
                    .offset(
                        x: CGFloat([-20, 15, -10, 20][i]),
                        y: CGFloat([-20, -35, 10, 15][i])
                    )
            }

            if cracked {
                // Çatlak
                Path { p in
                    p.move(to:    CGPoint(x: 55, y: 45))
                    p.addLine(to: CGPoint(x: 48, y: 60))
                    p.addLine(to: CGPoint(x: 58, y: 72))
                    p.addLine(to: CGPoint(x: 50, y: 88))
                }
                .stroke(Color(hex: "#A09000"), lineWidth: 2.5)
                .frame(width: 120, height: 150)

                // İçeriden bakan küçük göz
                Circle()
                    .fill(Color.black)
                    .frame(width: 8, height: 8)
                    .offset(x: -4, y: 10)
            }
        }
    }
}

// MARK: - Civciv (Blocky)

struct ChickView: View {
    var isSad: Bool = false
    var color: ChickenColor = .yellow

    var body: some View {
        ZStack {
            // Gövde — yuvarlak kare
            RoundedRectangle(cornerRadius: 28)
                .fill(color.body)
                .frame(width: 100, height: 88)

            // Karın
            Ellipse()
                .fill(color.belly)
                .frame(width: 54, height: 44)
                .offset(y: 10)

            // Baş
            RoundedRectangle(cornerRadius: 26)
                .fill(color.body)
                .frame(width: 82, height: 78)
                .offset(y: -78)

            // Tepedeki tüycükler
            ZStack {
                Ellipse()
                    .fill(color.bodyDark)
                    .frame(width: 10, height: 18)
                    .offset(x: -10, y: -122)
                Ellipse()
                    .fill(color.body)
                    .frame(width: 12, height: 22)
                    .offset(x: 0, y: -128)
                Ellipse()
                    .fill(color.bodyDark)
                    .frame(width: 10, height: 18)
                    .offset(x: 10, y: -122)
            }

            // Gözler
            BlockyEye(isSad: isSad).offset(x: -18, y: -82)
            BlockyEye(isSad: isSad).offset(x: 18, y: -82)

            // Gaga
            BlockyBeak().offset(y: -68)

            // Pembe yanaklar
            RoundedRectangle(cornerRadius: 6)
                .fill(Color.pink.opacity(0.4))
                .frame(width: 16, height: 10)
                .offset(x: -27, y: -76)
            RoundedRectangle(cornerRadius: 6)
                .fill(Color.pink.opacity(0.4))
                .frame(width: 16, height: 10)
                .offset(x: 27, y: -76)

            // Kanatlar
            BlockyWing(color: color).offset(x: -62, y: -5)
            BlockyWing(color: color, flipped: true).offset(x: 62, y: -5)

            // Bacaklar
            BlockyLegs().offset(y: 50)
        }
    }
}

// MARK: - Genç Tavuk (Blocky)

struct TeenChickenView: View {
    var isSad: Bool = false
    var color: ChickenColor = .yellow

    var body: some View {
        ZStack {
            // Gövde
            RoundedRectangle(cornerRadius: 32)
                .fill(color.body)
                .frame(width: 130, height: 112)

            // Karın
            Ellipse()
                .fill(color.belly)
                .frame(width: 70, height: 56)
                .offset(y: 12)

            // Baş
            RoundedRectangle(cornerRadius: 30)
                .fill(color.body)
                .frame(width: 100, height: 94)
                .offset(y: -96)

            // Küçük ibik (2 diş)
            HStack(spacing: 3) {
                RoundedRectangle(cornerRadius: 4)
                    .fill(Color(hex: "#E83030"))
                    .frame(width: 14, height: 18)
                RoundedRectangle(cornerRadius: 4)
                    .fill(Color(hex: "#E83030"))
                    .frame(width: 14, height: 24)
                RoundedRectangle(cornerRadius: 4)
                    .fill(Color(hex: "#E83030"))
                    .frame(width: 14, height: 18)
            }
            .offset(y: -156)

            // Gözler
            BlockyEye(isSad: isSad, size: 20).offset(x: -22, y: -100)
            BlockyEye(isSad: isSad, size: 20).offset(x: 22, y: -100)

            // Gaga
            BlockyBeak(large: true).offset(y: -84)

            // Pembe yanaklar
            RoundedRectangle(cornerRadius: 7)
                .fill(Color.pink.opacity(0.4))
                .frame(width: 20, height: 13)
                .offset(x: -33, y: -94)
            RoundedRectangle(cornerRadius: 7)
                .fill(Color.pink.opacity(0.4))
                .frame(width: 20, height: 13)
                .offset(x: 33, y: -94)

            // Kanatlar
            BlockyWing(color: color, large: true).offset(x: -76, y: -10)
            BlockyWing(color: color, large: true, flipped: true).offset(x: 76, y: -10)

            // Bacaklar
            BlockyLegs(large: true).offset(y: 62)
        }
    }
}

// MARK: - ChickChick Yetişkin (Blocky)

struct AdultChickenView: View {
    var isSad: Bool = false
    var color: ChickenColor = .yellow

    var body: some View {
        ZStack {
            // Kuyruk tüyleri
            ForEach(0..<3) { i in
                RoundedRectangle(cornerRadius: 8)
                    .fill(color.bodyDark)
                    .frame(width: 16, height: 44)
                    .rotationEffect(.degrees(Double(i - 1) * 22 + 165))
                    .offset(x: CGFloat(i - 1) * 18, y: 82)
            }

            // Gövde
            RoundedRectangle(cornerRadius: 38)
                .fill(color.body)
                .frame(width: 160, height: 140)

            // Karın
            Ellipse()
                .fill(color.belly)
                .frame(width: 88, height: 70)
                .offset(y: 16)

            // Baş
            RoundedRectangle(cornerRadius: 36)
                .fill(color.body)
                .frame(width: 120, height: 112)
                .offset(y: -118)

            // BÜYÜK İBİK (3 diş)
            HStack(spacing: 4) {
                RoundedRectangle(cornerRadius: 6)
                    .fill(Color(hex: "#E83030"))
                    .frame(width: 18, height: 24)
                RoundedRectangle(cornerRadius: 6)
                    .fill(Color(hex: "#C82020"))
                    .frame(width: 22, height: 34)
                RoundedRectangle(cornerRadius: 6)
                    .fill(Color(hex: "#E83030"))
                    .frame(width: 18, height: 28)
                RoundedRectangle(cornerRadius: 6)
                    .fill(Color(hex: "#C82020"))
                    .frame(width: 16, height: 20)
            }
            .offset(y: -188)

            // Sakal (wattle) — çene altı kırmızı
            HStack(spacing: 5) {
                Ellipse()
                    .fill(Color(hex: "#E83030"))
                    .frame(width: 18, height: 26)
                Ellipse()
                    .fill(Color(hex: "#C82020"))
                    .frame(width: 16, height: 22)
            }
            .offset(y: -90)

            // Gözler
            BlockyEye(isSad: isSad, size: 24).offset(x: -26, y: -124)
            BlockyEye(isSad: isSad, size: 24).offset(x: 26, y: -124)

            // Gaga
            BlockyBeak(large: true).offset(y: -106)

            // Pembe yanaklar
            RoundedRectangle(cornerRadius: 8)
                .fill(Color.pink.opacity(0.4))
                .frame(width: 24, height: 16)
                .offset(x: -40, y: -112)
            RoundedRectangle(cornerRadius: 8)
                .fill(Color.pink.opacity(0.4))
                .frame(width: 24, height: 16)
                .offset(x: 40, y: -112)

            // Kanatlar
            BlockyWing(color: color, large: true).offset(x: -94, y: -18)
            BlockyWing(color: color, large: true, flipped: true).offset(x: 94, y: -18)

            // Bacaklar
            BlockyLegs(large: true).offset(y: 78)
        }
    }
}

// MARK: - Ortak Parçalar (Blocky)

struct BlockyEye: View {
    var isSad: Bool = false
    var size: CGFloat = 17

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 4)
                .fill(Color.white)
                .frame(width: size, height: size)

            if isSad {
                // Üzgün göz: aşağı bakan yay
                Path { p in
                    p.move(to: CGPoint(x: 3, y: size * 0.35))
                    p.addQuadCurve(
                        to: CGPoint(x: size - 3, y: size * 0.35),
                        control: CGPoint(x: size / 2, y: size * 0.65)
                    )
                }
                .stroke(Color.black, lineWidth: 2)
                .frame(width: size, height: size)
            } else {
                RoundedRectangle(cornerRadius: 3)
                    .fill(Color.black)
                    .frame(width: size * 0.55, height: size * 0.6)
                    .offset(x: size * 0.05, y: size * 0.05)

                // Parlama
                Circle()
                    .fill(Color.white)
                    .frame(width: size * 0.22, height: size * 0.22)
                    .offset(x: size * 0.12, y: -size * 0.1)
            }
        }
    }
}

struct BlockyBeak: View {
    var large: Bool = false
    private var w: CGFloat { large ? 24 : 18 }
    private var h: CGFloat { large ? 14 : 10 }

    var body: some View {
        ZStack {
            // Üst çene
            RoundedRectangle(cornerRadius: 3)
                .fill(Color(hex: "#FF8C00"))
                .frame(width: w, height: h * 0.6)
                .offset(y: -h * 0.18)
            // Alt çene
            RoundedRectangle(cornerRadius: 3)
                .fill(Color(hex: "#E07000"))
                .frame(width: w * 0.8, height: h * 0.5)
                .offset(y: h * 0.22)
        }
        .frame(width: w, height: h)
    }
}

struct BlockyWing: View {
    var color: ChickenColor = .yellow
    var large: Bool = false
    var flipped: Bool = false

    private var w: CGFloat { large ? 48 : 36 }
    private var h: CGFloat { large ? 56 : 44 }

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 14)
                .fill(color.body)
                .frame(width: w, height: h)
            // Kanat alt detayı
            RoundedRectangle(cornerRadius: 8)
                .fill(color.bodyDark)
                .frame(width: w * 0.55, height: h * 0.35)
                .offset(y: h * 0.22)
        }
        .rotationEffect(.degrees(flipped ? 12 : -12))
        .scaleEffect(x: flipped ? -1 : 1)
    }
}

struct BlockyLegs: View {
    var large: Bool = false

    var body: some View {
        HStack(spacing: large ? 28 : 22) {
            SingleLeg(large: large)
            SingleLeg(large: large)
        }
    }
}

struct SingleLeg: View {
    var large: Bool = false

    var body: some View {
        VStack(spacing: 0) {
            // Bacak
            RoundedRectangle(cornerRadius: 2)
                .fill(Color(hex: "#FF8C00"))
                .frame(width: large ? 10 : 8, height: large ? 28 : 22)
            // Ayak parmakları
            HStack(spacing: 2) {
                ForEach(0..<3) { _ in
                    RoundedRectangle(cornerRadius: 3)
                        .fill(Color(hex: "#E07000"))
                        .frame(width: large ? 11 : 9, height: large ? 7 : 5)
                }
            }
        }
    }
}

// MARK: - Renk Yardımcısı

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let r = Double((int >> 16) & 0xFF) / 255
        let g = Double((int >> 8)  & 0xFF) / 255
        let b = Double(int & 0xFF) / 255
        self.init(red: r, green: g, blue: b)
    }
}

// MARK: - Önizleme

#Preview("Tüm Aşamalar") {
    ScrollView(.horizontal) {
        HStack(spacing: 40) {
            EggView(cracked: true)
            ChickView(color: .yellow)
            TeenChickenView(color: .red)
            AdultChickenView(color: .white)
        }
        .padding(40)
        .frame(height: 400)
    }
    .background(Color(hex: "#87CEEB"))
}
