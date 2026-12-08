# Linux Hardening Lab (Ubuntu Server)

1-haftalik amaliy kiberxavfsizlik laboratoriyasi: SSH xavfsizligi, huquqlar auditi, `sysctl` yadro sozlamalari va `Lynis` auditi.

## Tuzilma
- `configs/99-hardening.conf` — SSH port (2222), kalit-only autentifikatsiya, root kirishni bloklash.
- `configs/99-security.conf` — tarmoq va yadro (`rp_filter`, `tcp_syncookies`, `kptr_restrict`, `dmesg_restrict`) parametrlari.
- `scripts/harden_ubuntu.sh` — zaxira olib, konfiguratsiyalarni tekshirib qo'llovchi Bash skript.

## Bajarilgan ishlar
1. Alohida admin foydalanuvchi (`secadmin`) yaratildi va `sudo` guruhiga qo'shildi.
2. Ed25519 SSH kalit sozlandi; parol autentifikatsiyasi va `PermitRootLogin` o'chirildi; port `2222` ga o'zgartirildi.
3. `/etc/sudoers` auditi, SUID/SGID fayllar qidiruvi va `/tmp` himoyasi tekshirildi.
4. `Lynis` orqali tizim auditi o'tkazilib, yadro va xavfsizlik sozlamalari kuchaytirildi.

## Lynis Natijasi
- Boshlang'ich Hardening Index: `<BOSHLANGICH_BALL>`
- Yakuniy Hardening Index: `<YAKUNIY_BALL>`
