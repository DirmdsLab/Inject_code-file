#!/bin/bash

GAMES=(
    "App"
    "Cyberpunk 2077"
    "Grand Theft Auto V Enhanced"
    "Red Dead Redemption"
    "Red Dead Redemption 2"
    "STORY OF SEASONS A Wonderful Life"
)

echo "======================"
echo "       MENU"
echo "======================"
echo "1. First Setup"
echo "2. Mount Game"
echo "3. Heroic"
echo "4. Lutris"
echo "5. Steam"
echo "6. Minecraft Java"
echo "7. Osu"
echo "8. Pcsx2"
echo "00. Umount 'Mount Game'"
echo "0. Exit"
echo -n "options : "

read options

# options
case $options in
    1)
        echo "First setup"

        sudo cryptsetup open /dev/disk/by-uuid/fdee2858-d0f6-4a34-8185-26baeace6820 hddex --key-file /home/kuro/File/Temp/luks/luks-hdd.key
        sudo mount /dev/mapper/hddex /home/kuro/File/Software/Storage/HDD/hddex/      
    
        ;;
    2)
        echo "Mount Game"
        SOURCE_BASE="$HOME/File/Software/Storage/HDD/hddex/File/Game/Heroic"
        TARGET_BASE="$HOME/Games/Heroic/Prefixes/default"


        for GAME in "${GAMES[@]}"; do
            SRC="$SOURCE_BASE/$GAME"
            DST="$TARGET_BASE/$GAME"

            mkdir -p "$DST"

            # Mount bind
            sudo mount --bind "$SRC" "$DST"

            echo "Mounted $SRC -> $DST"
        done

        echo "Lutris Mount"
        sudo mount --bind "$HOME/File/Software/Storage/HDD/hddex/File/Game/Lutris/" "$HOME/Games/Lutris/"

        ;;
    3)
        echo "Var Mount"
        sudo mount --bind "$HOME/File/Software/Storage/HDD/hddex/File/App/com.heroicgameslauncher.hgl/" "$HOME/.var/app/com.heroicgameslauncher.hgl"
        sudo mount --bind "$HOME/File/Software/Storage/HDD/hddex/File/App/net.lutris.Lutris/" "$HOME/.var/app/net.lutris.Lutris"
        ;;
    4)
        echo "Lutris Games"
        echo "======================"
        echo "       MENU"
        echo "======================"
        echo "1. Start Lutris"
        echo "2. Hollow Knight"

        echo -n "game : "
        read gamelutris
        
        case $gamelutris in
            1)
                echo "Start Lutris"
                flatpak run net.lutris.Lutris
                ;;
            2)
                echo "Start Hollow Knight"
                ./lutris/game-hk-lutris.sh
                ;;
        esac


        ;;
    5)
        echo "Steam Games"
        echo "======================"
        echo "       MENU"
        echo "======================"
        echo "1. Steam User missing"
        echo "2. RE4"
        echo "3. Stellar Blade"

        echo -n "game : "
        read gamesteam
        
        mkdir -p $HOME/.var/app/com.valvesoftware.Steam/

        case $gamesteam in
            1)
                echo "Mount Steam user"
                #./steam/steam-userlinuxbtw.sh
                echo "Start Steam 'flatpak run com.valvesoftware.Steam'"
                ;;
            2)
                echo "Mount RE4"
                ./steam/steam-re4.sh
                echo "Start Steam 'flatpak run com.valvesoftware.Steam'"
                ;;
            3)
                echo "Mount Stellar Blade"
                ./steam/steam-sb.sh
                echo "Start Steam 'flatpak run com.valvesoftware.Steam'"
                ;;
        esac
        

        ;;
    6)
        echo "Minecraft Java"
        $HOME/File/Software/Game/Minecraft/PrismLauncher-Linux-x86_64.AppImage
        ;;
    7)
        echo "Osu"
        ./osu/osu-cachy.sh
        ;;
    8)
        echo "Pcsx2"
        mangohud /home/kuro/Games/PS2/App/pcsx2-v2.7.143-linux-appimage-x64-Qt.AppImage
        ;;
    00)
        echo "Unmount Game"

        SOURCE_BASE="$HOME/File/Software/Storage/HDD/hddex/File/Game/Heroic"
        TARGET_BASE="$HOME/Games/Heroic/Prefixes/default"

        for GAME in "${GAMES[@]}"; do
            DST="$TARGET_BASE/$GAME"

            if mount | grep -q "$DST"; then
                sudo umount "$DST"
                echo "Unmounted $DST"
            else
                echo "Not mounted: $DST"
            fi
        done

        echo "Unmount Lutris"

        if mount | grep -q "$HOME/Games/Lutris"; then
            sudo umount "$HOME/Games/Lutris"
            echo "Unmounted Lutris"
        else
            echo "Lutris not mounted"
        fi
        ;;

    0)
        echo "Keluar dari program..."
        ;;
    *)
        echo "options tidak valid."
        ;;
esac

echo "Program selesai."
exit 0