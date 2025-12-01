
---

# 🚀 PHP Version Switcher + Laravel Commands (cPanel SSH)

A simple interactive Bash tool to **switch PHP versions in cPanel terminal** and run common **Laravel & Composer commands** easily.

---

## 📥 Installation (via GitHub)

```bash
git clone https://github.com/iamtakdir/cpanel-terminal-php-version-switcher.git
cd cpanel-terminal-php-version-switcher
```

---

## 📥 Quick Install (via Wget)

```bash
wget https://raw.githubusercontent.com/iamtakdir/cpanel-terminal-php-version-switcher/main/php-switcher.sh -O php-switcher.sh
```

---

## 📥 Quick Install (via Curl)

```bash
curl -o php-switcher.sh https://raw.githubusercontent.com/iamtakdir/cpanel-terminal-php-version-switcher/main/php-switcher.sh
```

---

## 🔑 Make the script executable

```bash
chmod +x php-switcher.sh
```

---

## ▶️ Run the script

```bash
./php-switcher.sh
```

---

## 🧰 Usage

When you run the script:

1. It detects all available PHP versions (ea-php80, ea-php81, ea-php82, etc.)
2. You select the PHP version (example: `82` for PHP 8.2)
3. A simple menu appears:

```
1. Composer install
2. php artisan migrate
3. php artisan migrate:fresh --seed
4. php artisan serve
5. php artisan cache:clear
6. php artisan optimize
7. php artisan config:clear
8. php artisan route:clear
9. Composer update
10. Composer dump-autoload
11. php artisan optimize:clear
12. Backup Database
0. Exit
```

Choose any option and the script runs it using your selected PHP version.

---

## 🔥 Features

* Switch PHP CLI version instantly (temporary per session)
* Run Laravel artisan commands under selected PHP
* Run Composer with correct PHP version
* Automatic MySQL database backups (timestamped `.sql` files)
* Beginner-friendly interactive menu

---

## 🤝 Contribution

This script is created and maintained by **Takdirul Islam (Takdir)**.
Fork, PR, and improvements are welcome.

GitHub: **[https://github.com/iamtakdir](https://github.com/iamtakdir)**

---

# Thank you for using this script! 🚀
