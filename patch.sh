#!/usr/bin/env bash

r="$(dirname $0)"
o="$r/out"
f="$o/fonts"

rm -rf "$o"
mkdir -p "$f"

for suffix in '' '-l'; do
	name="berkeley-mono-typeface$suffix"
	zip="$r/$name.zip"
	dir="$o/$name"

	mkdir -p "$dir"
	unzip -j "$zip" \
		'berkeley-mono/TTF/*.ttf' \
		'berkeley-mono-variable/TTF/*.ttf' \
		-d "$dir"
done

cp -r "$o/berkeley-mono-typeface" "$f/BerkeleyMono"

mkdir -p "$f/BerkeleyMonoNF" "$f/BerkeleyMonoLNF"
docker run -it --rm \
	-v "$o:/o:z" -w /o \
	--entrypoint /bin/sh nerdfonts/patcher -c "$(cat <<"SCRIPT"
patchfonts() {
	src="$1"
	suffix="$2"

	for style in Regular Bold Italic BoldItalic; do
		fontforge -script /nerd/font-patcher \
			-out "fonts/BerkeleyMono${suffix}" \
			--name "BerkeleyMono${suffix}-$style" \
			--complete \
			"$src/BerkeleyMono-${style}.ttf" &
		fontforge -script /nerd/font-patcher \
			-out "fonts/BerkeleyMono${suffix}" \
			--name "BerkeleyMono${suffix}P-$style" \
			--complete --variable-width-glyphs \
			"$src/BerkeleyMono-${style}.ttf" &
	done
}
patchfonts berkeley-mono-typeface NF
patchfonts berkeley-mono-typeface-l LNF
wait
SCRIPT
)"
