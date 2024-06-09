FONT    ?= berkeley-mono-typeface.zip
FONTDIR ?= $(HOME)/.local/share/fonts/BerkeleyMono

.PHONY: all
all: patched/.patched

.PHONY: install
install: all
	trash -f $(FONTDIR)
	cp -r patched $(FONTDIR)
	fc-cache -rf

patched/.patched: fonts/.unzip
	rm -rf patched
	mkdir -p patched
	find fonts/ -name '*.ttf' -exec cp '{}' patched/ ';'
	docker run --rm -v $(PWD)/fonts/berkeley-mono/TTF:/in:z -v $(PWD)/patched:/out:z nerdfonts/patcher --complete
	docker run --rm -v $(PWD)/fonts/berkeley-mono/TTF:/in:z -v $(PWD)/patched:/out:z nerdfonts/patcher --complete --variable-width-glyphs
	touch $@

fonts/.unzip: $(FONT)
	rm -rf fonts
	mkdir -p fonts
	(cd fonts; unzip ../$<)
	touch $@
