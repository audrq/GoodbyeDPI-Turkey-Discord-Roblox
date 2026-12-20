# GoodbyeDPI-Turkey — Sadece Discord ve Roblox

[cagritaskn/GoodbyeDPI-Turkey](https://github.com/cagritaskn/GoodbyeDPI-Turkey) (v0.2.3rc3) temel alınarak hazırlanmış, **yalnızca Discord ve Roblox trafiğine etki eden** sade bir kurulum. Diğer siteler ve uygulamalar (Steam, tarayıcı vb.) GoodbyeDPI'dan etkilenmez.

Orijinal proje: [ValdikSS/GoodbyeDPI](https://github.com/ValdikSS/GoodbyeDPI) → [cagritaskn/GoodbyeDPI-Turkey](https://github.com/cagritaskn/GoodbyeDPI-Turkey). Program dosyaları (`x86_64/`) orijinal sürümden değiştirilmeden alınmıştır.

## Orijinalden farkları

- `--blacklist blacklist.txt` eklendi: GoodbyeDPI yalnızca listedeki alan adlarına (ve alt alan adlarına) uygulanır.
- Yandex DNS yönlendirmesi (`--dns-addr ...`) kaldırıldı. Bunun yerine Windows'un şifreli DNS'i (DoH) kullanılır. Şifresiz DNS, Roblox görsel sunucusunu (`tr.rbxcdn.com`) çözemediği için görseller yüklenmiyordu.
- Sadece 64 bit dosyalar ve temel üç betik bırakıldı.

## Kurulum

1. Klasörü boşluk içermeyen bir yere çıkar, örneğin `C:\GoodbyeDPI`. Kurulumdan sonra taşıma.
2. **Şifreli DNS'i aç:** Ayarlar → Ağ ve İnternet → (Ethernet veya Wi-Fi) → DNS sunucusu ataması → Düzenle → El ile → IPv4 açık
   - Tercih edilen: `1.1.1.1`, Şifreli (yalnızca HTTPS)
   - Alternatif: `1.0.0.1` (veya `8.8.8.8`), Şifreli (yalnızca HTTPS)
3. `turkey_dnsredir.cmd` dosyasını **yönetici olarak** çalıştırıp dene (servis kurmadan çalıştırır).
4. Çalışıyorsa `service_install_dnsredir_turkey.cmd` dosyasını **yönetici olarak** çalıştır. Program her açılışta otomatik başlar.

Kaldırmak için `service_remove.cmd` dosyasını yönetici olarak çalıştır.

## Liste

`blacklist.txt` dosyasında her satırda bir alan adı bulunur. Alt alan adları otomatik kapsanır. Listeyi değiştirdikten sonra servisi yeniden başlat (yönetici PowerShell):

```powershell
sc.exe stop GoodbyeDPI; sc.exe start GoodbyeDPI
```

## Dosyalar

| Dosya | Görevi |
|---|---|
| `blacklist.txt` | GoodbyeDPI'ın uygulanacağı alan adları |
| `turkey_dnsredir.cmd` | Servis kurmadan deneme |
| `service_install_dnsredir_turkey.cmd` | Servisi kurar (otomatik başlar) |
| `service_remove.cmd` | Servisi ve WinDivert'i kaldırır |
| `x86_64/` | `goodbyedpi.exe`, `WinDivert.dll`, `WinDivert64.sys` (orijinal) |
| `licenses/` | Lisans metinleri |

## Lisans

GoodbyeDPI Apache License 2.0 ile lisanslıdır (`licenses/LICENSE-goodbyedpi.txt`). WinDivert, uthash ve getline kendi lisanslarıyla dağıtılır (`licenses/`). Bu repodaki değişiklikler yalnızca betiklerde ve `blacklist.txt` dosyasındadır.
