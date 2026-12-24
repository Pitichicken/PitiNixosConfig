{ pkgs, ... }:

let
    png=./images/swords.png;
    text=./images/text;
    adwaita="${pkgs.adwaita-icon-theme}/share/icons/Adwaita";

    #hyprland only draws the hyprcursor format, xcursor is for apps and i3
    saoSwords=pkgs.runCommand "sao-swords-cursor" {
        nativeBuildInputs=[ pkgs.imagemagick pkgs.xcursorgen pkgs.hyprcursor pkgs.xcur2png ];
    } ''
        export HOME=$TMPDIR
        theme=$out/share/icons/SAO-Swords
        mkdir -p $theme/cursors build

        #12 frames, the glint runs down the blade then a pause on the last one
        delay() {
            if [ $1 -eq 11 ]; then echo 1200; else echo 55; fi
        }

        #hotspot is the black sword tip, at 3,3 on 64px
        for size in 24 32 48 64; do
            magick ${png} -resize ''${size}x$size build/$size.png
            hot=$(((3*size+32)/64))
            echo "$size $hot $hot build/$size.png" >> build/left_ptr.cfg
        done
        xcursorgen build/left_ptr.cfg $theme/cursors/left_ptr
        for alias in default arrow top_left_arrow left_arrow; do
            ln -s left_ptr $theme/cursors/$alias
        done

        #text cursor hotspot is the middle of the blade, 32,40 on 64px
        for size in 24 32 48 64; do
            for i in $(seq 0 11); do
                magick ${text}/$i.png -resize ''${size}x$size build/text_''${size}_$i.png
                echo "$size $((size/2)) $(((40*size+32)/64)) build/text_''${size}_$i.png $(delay $i)" >> build/text.cfg
            done
        done
        xcursorgen build/text.cfg $theme/cursors/text
        for alias in xterm ibeam; do
            ln -s text $theme/cursors/$alias
        done
        printf '[Icon Theme]\nName=SAO-Swords\nInherits=Adwaita\n' > $theme/index.theme

        hyprcursor-util --extract ${adwaita} -o build
        src=build/extracted_Adwaita
        arrow=$src/hyprcursors/default
        rm -f $arrow/*.png
        for size in 24 32 48 64 96; do
            magick ${png} -resize ''${size}x$size $arrow/swords_$size.png
        done
        {
            echo "resize_algorithm=bilinear"
            echo "hotspot_x=0.047"
            echo "hotspot_y=0.047"
            for size in 24 32 48 64 96; do echo "define_size=$size, swords_$size.png"; done
            for alias in left_ptr arrow top_left_arrow left_arrow; do echo "define_override=$alias"; done
        } > $arrow/meta.hl

        ibeam=$src/hyprcursors/text
        rm -f $ibeam/*.png
        {
            echo "resize_algorithm=bilinear"
            echo "hotspot_x=0.5"
            echo "hotspot_y=0.625"
            for size in 24 32 48 64 96; do
                for i in $(seq 0 11); do
                    magick ${text}/$i.png -resize ''${size}x$size $ibeam/text_''${size}_$i.png
                    echo "define_size=$size, text_''${size}_$i.png, $(delay $i)"
                done
            done
            echo "define_override=xterm"
            echo "define_override=ibeam"
        } > $ibeam/meta.hl

        printf 'name=SAO-Swords\ndescription=Crossed swords pointer\nversion=0.1\ncursors_directory=hyprcursors\n' > $src/manifest.hl
        hyprcursor-util --create $src -o build
        cp build/theme_SAO-Swords/manifest.hl $theme/
        cp -r build/theme_SAO-Swords/hyprcursors $theme/
    '';
in
{
    home.packages=[ pkgs.adwaita-icon-theme ];

    home.pointerCursor={
        enable=true;
        name="SAO-Swords";
        package=saoSwords;
        size=24;
        gtk.enable=true;
        x11.enable=true;
    };
}
