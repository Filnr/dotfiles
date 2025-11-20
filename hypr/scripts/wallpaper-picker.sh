#!/bin/bash

# Diretório com os wallpapers
WALLPAPER_DIR="$HOME/Wallpapers"
WALLPAPER_STATIC="$HOME/Wallpapers/static"
WALLPAPER_DYNAMIC="$HOME/Wallpapers/dynamic"

# Escolhe a imagem com wofi
SELECTED=$(ls "$WALLPAPER_DIR" | wofi --dmenu --prompt "Escolha o tipo de wallpaper")

# Sai se nada foi selecionado
[ -z "$SELECTED" ] && exit

case "$SELECTED" in
    "static")
        IMG=$(ls "$WALLPAPER_STATIC" | wofi --dmenu --prompt "Escolha o wallpaper")

        [ -z "$IMG" ] && exit

        #Desativa o mpvaper e o hypaper para reiniciar e evitar problemas
        pkill mpvpaper
        pkill hypaper
  
        #Ativa o hypaper
        hyprpaper

        hyprctl hyprpaper unload all
        hyprctl hyprpaper preload "$WALLPAPER_STATIC/$IMG"
        hyprctl hyprpaper wallpaper "eDP-1,$WALLPAPER_STATIC/$IMG"
        ;;

    "dynamic")
        IMG2=$(ls "$WALLPAPER_DYNAMIC" | wofi --dmenu --prompt "Escolha o wallpaper dinâmico")

        [ -z "$IMG2" ] && exit

        FILE="$WALLPAPER_DYNAMIC/$IMG2"

        # Garante que o arquivo existe
        [ ! -f "$FILE" ] && notify-send "Erro" "Arquivo não encontrado!" && exit

        # Mata o hyprpaper pra evitar conflito
        pkill hyprpaper
        pkill mpvpaper

        # Inicia o live wallpaper em segundo plano
        mpvpaper -f -o "no-audio loop" eDP-1 "$FILE"
        mpvpaper -f -o "no-audio loop" HDMI-A-1 "$FILE"
        ;;

    *)
        FULL_PATH="$WALLPAPER_DIR/$SELECTED"
        if [ -f "$FULL_PATH" ]; then
            hyprctl hyprpaper unload all
            hyprctl hyprpaper preload "$FULL_PATH"
            hyprctl hyprpaper wallpaper "eDP-1,$FULL_PATH"
        fi
        ;;
esac
