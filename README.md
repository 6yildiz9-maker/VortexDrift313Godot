# Vortex Drift 313

Godot 4.x ile mobil Android odaklı neon endless-action MVP.

## Bu sürümde var

- Portrait 1080x1920 mobil ayarı
- 3 şeritli neon yol
- Tek parmak kontrol: sola/sağa swipe veya ekranın sol/sağ tarafına tap
- Yukarı swipe ile mavi/kırmızı faz değişimi
- Aynı fazdaki engelden geçince skor ve voltaj
- Farklı fazda çarpışınca game over
- Near miss puanı, voltaj ve combo çarpanı
- Klavye testleri: Sol/Sağ ok, Space faz değişimi, R restart

## Açma

1. Godot 4.2+ kur.
2. Godot Project Manager'da `Import` seç.
3. Bu klasördeki `project.godot` dosyasını seç.
4. `F5` ile çalıştır.

## Android export

Godot'ta `Editor > Manage Export Templates` ile export template kurulduktan sonra:

1. `Project > Export` menüsünden Android preset ekle.
2. Paket adı örneği: `com.vortexdrift.game`
3. Portrait orientation korunmalı.
4. Debug APK ile cihazda test et.

