FONTDIR ?= ~/.local/share/fonts

.PHONY: all
all: patch ;

.PHONY: patch
patch: out/.patched ;

.PHONY: install
install: patch
	mkdir -p $(FONTDIR)
	for f in $$(ls out/fonts); do \
		trash -f $(FONTDIR)/$$f; \
		cp -r out/fonts/$$f $(FONTDIR)/$$f; \
	done
	fc-cache -rf

out/.patched: berkeley-mono-typeface.zip berkeley-mono-typeface-l.zip
	bash patch.sh
	touch $@

.PHONY: clean
clean:
	rm -rf out/
