# dotfiles

Ümit'in kabuk ayarları. Şimdilik sadece bash aliasları var.

| Dosya | Ne |
| --- | --- |
| `bash/aliases.sh` | Aliaslar |
| `install.sh` | Aliasları `~/.bash_aliases` olarak kurar, `~/.bashrc`'ye yükleme satırı ekler |

## Aliaslar

| Alias | Ne yapar |
| --- | --- |
| `up` | `apt update`, `full-upgrade`, `autoremove --purge`, `autoclean` |
| `ll` | `ls -l` |
| `la` | `ls -A` |
| `reload` | `~/.bashrc`'yi yeniden yükler |
| `cls` | Ekranı temizler, `fastfetch` çalıştırır |
| `rcc` | `reload` + `cls` |

`up` için `sudo`, `cls` için `fastfetch` gerekir. Sunucularda ikisini de `provision-server` reposundaki `post-install.sh` kurar. Root olarak `sudo` şifre sormadan çalışır, yani `up` sunucuda da aynen çalışır.

## Kurulum

### Sunucuya

Elle bir şey yapman gerekmez. `provision-server.sh` bu repoyu kendi bilgisayarına indirir, `.git` olmadan SSH üzerinden sunucunun `/root/.dotfiles` klasörüne kopyalar ve `install.sh`'yi çalıştırır. Repo gizli kalır ve sunucuya hiçbir GitHub anahtarı ya da token konmaz.

### Kendi bilgisayarına

```bash
git clone git@github.com:umityatarkalkmaz/dotfiles.git ~/dotfiles
~/dotfiles/install.sh
source ~/.bashrc
```

`install.sh` tekrar çalıştırılabilir:

- `~/.bash_aliases` zaten aynıysa dokunmaz.
- Farklıysa eskisini `~/.bash_aliases.bak.<tarih>` olarak yedekler.
- `~/.bashrc` zaten `.bash_aliases`'ı yüklüyorsa ona satır eklemez. Debian'da normal kullanıcıda bu satır hazır gelir, root'ta gelmez.

## Alias eklemek

```bash
vim bash/aliases.sh
git commit -am "Add alias" && git push
```

Kurulu bir sunucuyu güncellemek için kendi bilgisayarından (örnek: `conan`):

```bash
git -C ~/dotfiles pull
tar -C ~/dotfiles --exclude=.git -czf - . | ssh conan 'rm -rf /root/.dotfiles && mkdir -m 700 /root/.dotfiles && tar -xzf - -C /root/.dotfiles && bash /root/.dotfiles/install.sh'
```
