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

# ====== Color Definitions ======
RED="\e[31m"
GREEN="\e[32m"
YELLOW="\e[33m"
BLUE="\e[34m"
MAGENTA="\e[35m"
CYAN="\e[36m"
BOLD="\e[1m"
RESET="\e[0m"

# Clear screen on start
clear

echo -e "${BOLD}${CYAN}==============================================${RESET}"
echo -e "${BOLD}${GREEN}   PHP Version Switcher & Laravel Helper${RESET}"
echo -e "${BOLD}${CYAN}==============================================${RESET}"
echo -e "${YELLOW}Author:${RESET} ${GREEN}Takdirul Islam (Takdir)${RESET}"
echo -e "${YELLOW}GitHub:${RESET} ${CYAN}https://github.com/iamtakdir${RESET}"
echo ""

# ====== Detect available EA-PHP versions ======
PHP_VERSIONS=($(ls -1 /opt/cpanel | grep ea-php | sed 's/ea-php//g' | sort -n))

choose_php_version() {
    echo -e "${BOLD}${BLUE}Available PHP versions:${RESET}"
    echo -e "${CYAN}------------------------${RESET}"
    for ver in "${PHP_VERSIONS[@]}"; do
        echo -e "  ${GREEN}PHP $ver${RESET}"
    done
    echo -e "${CYAN}------------------------${RESET}"
    echo ""
    read -p "$(echo -e ${YELLOW}Enter PHP version you want to use \(${GREEN}e.g., 82 for PHP 8.2${YELLOW}\): ${RESET})" PHP_CHOICE

    PHP_PATH="/opt/cpanel/ea-php$PHP_CHOICE/root/usr/bin/php"

    if [[ -f "$PHP_PATH" ]]; then
        echo -e "${GREEN}✅ Using PHP:${RESET} ${CYAN}$PHP_PATH${RESET}"
    else
        echo -e "${RED}❌ PHP version not found!${RESET} ${YELLOW}Please try again.${RESET}"
        echo ""
        choose_php_version
    fi
}

# ====== Database Backup Function ======
backup_database() {
    echo -e "${BOLD}${MAGENTA}========== DATABASE BACKUP ==========${RESET}"

    read -p "$(echo -e ${YELLOW}Enter Database Name:${RESET} )" DB_NAME
    read -p "$(echo -e ${YELLOW}Enter Database User:${RESET} )" DB_USER
    read -s -p "$(echo -e ${YELLOW}Enter Database Password:${RESET} )" DB_PASS
    echo ""

    BACKUP_DIR="./backups"
    mkdir -p "$BACKUP_DIR"

    TIMESTAMP=$(date +"%Y-%m-%d-%H-%M")
    FILE_NAME="$BACKUP_DIR/backup-$DB_NAME-$TIMESTAMP.sql"

    echo ""
    echo -e "${CYAN}Creating backup...${RESET}"

    mysqldump -u"$DB_USER" -p"$DB_PASS" "$DB_NAME" > "$FILE_NAME"

    if [[ $? -eq 0 ]]; then
        echo -e "${GREEN}✅ Backup successful!${RESET}"
        echo -e "${YELLOW}Saved as:${RESET} ${CYAN}$FILE_NAME${RESET}"
    else
        echo -e "${RED}❌ Backup failed!${RESET}"
    fi
}

# ====== Main Interactive Menu ======
command_menu() {
    while true; do
        echo ""
        echo -e "${BOLD}${BLUE}============= COMMAND MENU =============${RESET}"
        echo -e " ${GREEN}1${RESET}.  ${CYAN}Composer install${RESET}"
        echo -e " ${GREEN}2${RESET}.  ${CYAN}php artisan migrate${RESET}"
        echo -e " ${GREEN}3${RESET}.  ${CYAN}php artisan migrate:fresh --seed${RESET}"
        echo -e " ${GREEN}4${RESET}.  ${CYAN}php artisan serve${RESET}"
        echo -e " ${GREEN}5${RESET}.  ${CYAN}php artisan cache:clear${RESET}"
        echo -e " ${GREEN}6${RESET}.  ${CYAN}php artisan optimize${RESET}"
        echo -e " ${GREEN}7${RESET}.  ${CYAN}php artisan config:clear${RESET}"
        echo -e " ${GREEN}8${RESET}.  ${CYAN}php artisan route:clear${RESET}"
        echo -e " ${GREEN}9${RESET}.  ${CYAN}Composer update${RESET}"
        echo -e " ${GREEN}10${RESET}. ${CYAN}Composer dump-autoload${RESET}"
        echo -e " ${GREEN}11${RESET}. ${CYAN}php artisan optimize:clear${RESET}"
        echo -e " ${GREEN}12${RESET}. ${MAGENTA}Backup database${RESET}"
        echo -e " ${RED}0${RESET}.  ${YELLOW}Exit${RESET}"
        echo -e "${BOLD}${BLUE}========================================${RESET}"
        read -p "$(echo -e ${YELLOW}Choose an option:${RESET} )" OPTION

        echo ""

        case $OPTION in
            1)
                echo -e "${CYAN}Running:${RESET} ${GREEN}composer install${RESET}"
                $PHP_PATH /usr/bin/composer install
                ;;
            2)
                echo -e "${CYAN}Running:${RESET} ${GREEN}php artisan migrate${RESET}"
                $PHP_PATH artisan migrate
                ;;
            3)
                echo -e "${CYAN}Running:${RESET} ${GREEN}php artisan migrate:fresh --seed${RESET}"
                $PHP_PATH artisan migrate:fresh --seed
                ;;
            4)
                echo -e "${CYAN}Running:${RESET} ${GREEN}php artisan serve${RESET}"
                $PHP_PATH artisan serve
                ;;
            5)
                echo -e "${CYAN}Running:${RESET} ${GREEN}php artisan cache:clear${RESET}"
                $PHP_PATH artisan cache:clear
                ;;
            6)
                echo -e "${CYAN}Running:${RESET} ${GREEN}php artisan optimize${RESET}"
                $PHP_PATH artisan optimize
                ;;
            7)
                echo -e "${CYAN}Running:${RESET} ${GREEN}php artisan config:clear${RESET}"
                $PHP_PATH artisan config:clear
                ;;
            8)
                echo -e "${CYAN}Running:${RESET} ${GREEN}php artisan route:clear${RESET}"
                $PHP_PATH artisan route:clear
                ;;
            9)
                echo -e "${CYAN}Running:${RESET} ${GREEN}composer update${RESET}"
                $PHP_PATH /usr/bin/composer update
                ;;
            10)
                echo -e "${CYAN}Running:${RESET} ${GREEN}composer dump-autoload${RESET}"
                $PHP_PATH /usr/bin/composer dump-autoload
                ;;
            11)
                echo -e "${CYAN}Running:${RESET} ${GREEN}php artisan optimize:clear${RESET}"
                $PHP_PATH artisan optimize:clear
                ;;
            12)
                backup_database
                ;;
            0)
                echo -e "${GREEN}Goodbye! 👋${RESET}"
                exit 0
                ;;
            *)
                echo -e "${RED}❌ Invalid option, please try again.${RESET}"
                ;;
        esac
    done
}

# Run sequence
choose_php_version
command_menu
