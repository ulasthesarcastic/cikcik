# Cikcik - Tavuk Oyunu


## Proje özeti
Kızım için yapılan iOS uygulaması. Tamagotchi benzeri etkileşimli tavuk oyunu.
iPad ve iPhone'da çalışacak. SwiftUI + Swift ile yapılıyor.

## Karakterler
4 büyüme aşaması var, hepsi kod ile çiziliyor (hazır asset yok):
1. **Yumurta** — başlangıç, çatlamış yumurta
2. **Civciv** — sarı, küçük, tepesinde tüycükler
3. **Genç tavuk** — orta boy, küçük ibik
4. **Cikcik** — tam yetişkin, büyük ibik ve sakal

Karakterler SVG/SwiftUI shapes ile çizildi, karikatür/çizgi film tarzı.

## Planlanan mekanikler
- Kafaya dokunca gıdaklasın, sarsılsın
- Karnına dokunca zıplasın
- Okşayınca kalpler çıksın, mutlu ses gelsin
- Bir süre dokunulmazsa üzgün bakışlarla baksın
- Belirli süre geçtikten + yeterince yemek yiyince + yeterince sevilince → yaş atlasın
- Sol üst köşede yuvarlak yaş göstergesi (mevcut yaş/aşama yazısıyla)
- 4 aşama: Yumurta (0) → Civciv (1) → Genç Tavuk (2) → Cikcik (3)

## Teknik kararlar
- SwiftUI + Swift
- Xcode projesi adı: ChickChick (klasör adı böyle kaldı, görünen ad Cikcik)
- GitHub: https://github.com/ulasthesarcastic/cikcik
- Animasyonlar: SwiftUI animations (withAnimation, spring)
- Ses: AVFoundation
- Hedef: iOS 16+, iPhone ve iPad

## Görsel stil
- Renkler: sarı (#F5C842, #FFE066), turuncu gaga (#FF8C00), kırmızı ibik (#E83030)
- Karın rengi: açık sarı (#FDE88A)
- Kanatlar: koyu sarı (#E8B030)
- Zemim: yeşil (#8BC34A)
- Büyük, parlak gözler — çocuk dostu karikatür tarzı
- Pembe yanaklar

## Konuşma geçmişi özeti
Bu proje claude.ai'da Ulaş ile birlikte tasarlandı.
Karakterler ve büyüme aşamaları SVG olarak çizilip onaylandı.
Şimdi SwiftUI uygulamasına geçiliyor.
