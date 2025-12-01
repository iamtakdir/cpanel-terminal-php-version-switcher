#!/bin/bash

# =====================================================================
#  PHP Version Switcher + Laravel Utility Script + DB Backup
#  Author: Takdirul Islam (Takdir)
#  GitHub: https://github.com/iamtakdir
#  Repository: https://github.com/iamtakdir/cpanel-terminal-php-version-switcher
#
#  Description:
#  A beginner-friendly interactive Bash tool to:
#  ➤ Switch PHP versions in cPanel terminal (ea-php80, 81, 82, etc.)
#  ➤ Run Composer & Laravel Artisan commands under selected PHP
#  ➤ Backup MySQL databases with timestamped .sql files
#
#  Contribution:
#  Script created, maintained and enhanced by Takdirul Islam.
#  Feel free to fork, improve, or extend with PR.
# =====================================================================


# ====== Detect available EA-PHP versions ======
PHP_VERSIONS=($(ls -1 /opt/cpanel | grep ea-php | sed 's/ea-php//g' | sort -n))

choose_php_version() {
    echo "Available PHP versions:"
    echo "------------------------"
    for ver in "${PHP_VERSIONS[@]}"; do
        echo "PHP $ver"
    done
    echo "------------------------"
    read -p "Enter PHP version you want to use (e.g., 82 for PHP 8.2): " PHP_CHOICE

    PHP_PATH="/opt/cpanel/ea-php$PHP_CHOICE/root/usr/bin/php"

    if [[ -f "$PHP_PATH" ]]; then
        echo "Using PHP: $PHP_PATH"
    else
        echo "❌ PHP version not found! Try again."
        choose_php_version
    fi
}

# ====== Database Backup Function ======
backup_database() {
    echo "========== DATABASE BACKUP =========="

    read -p "Enter Database Name: " DB_NAME
    read -p "Enter Database User: " DB_USER
    read -s -p "Enter Database Password: " DB_PASS
    echo ""

    BACKUP_DIR="./backups"
    mkdir -p $BACKUP_DIR

    TIMESTAMP=$(date +"%Y-%m-%d-%H-%M")
    FILE_NAME="$BACKUP_DIR/backup-$DB_NAME-$TIMESTAMP.sql"

    echo ""
    echo "Creating backup..."

    mysqldump -u"$DB_USER" -p"$DB_PASS" "$DB_NAME" > "$FILE_NAME"

    if [[ $? -eq 0 ]]; then
        echo "✅ Backup successful!"
        echo "Saved as: $FILE_NAME"
    else
        echo "❌ Backup failed!"
    fi
}


# ====== Main Interactive Menu ======
command_menu() {
    while true; do
        echo ""
        echo "========= COMMAND MENU ========="
        echo "1. Composer Install"
        echo "2. php artisan migrate"
        echo "3. php artisan migrate:fresh --seed"
        echo "4. php artisan serve"
        echo "5. php artisan cache:clear"
        echo "6. php artisan optimize"
        echo "7. php artisan config:clear"
        echo "8. php artisan route:clear"
        echo "9. Composer Update"
        echo "10. Composer Dump-Autoload"
        echo "11. php artisan optimize:clear"
        echo "12. Backup Database"
        echo "0. Exit"
        echo "================================"
        read -p "Choose an option: " OPTION

        case $OPTION in
            1)
                $PHP_PATH /usr/bin/composer install
                ;;
            2)
                $PHP_PATH artisan migrate
                ;;
            3)
                $PHP_PATH artisan migrate:fresh --seed
                ;;
            4)
                $PHP_PATH artisan serve
                ;;
            5)
                $PHP_PATH artisan cache:clear
                ;;
            6)
                $PHP_PATH artisan optimize
                ;;
            7)
                $PHP_PATH artisan config:clear
                ;;
            8)
                $PHP_PATH artisan route:clear
                ;;
            9)
                $PHP_PATH /usr/bin/composer update
                ;;
            10)
                $PHP_PATH /usr/bin/composer dump-autoload
                ;;
            11)
                $PHP_PATH artisan optimize:clear
                ;;
            12)
                backup_database
                ;;
            0)
                echo "Goodbye!"
                exit 0
                ;;
            *)
                echo "❌ Invalid option, try again."
                ;;
        esac
    done
}

# Run sequence
choose_php_version
command_menu
