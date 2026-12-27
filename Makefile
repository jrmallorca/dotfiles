# -----------------------------------------------------------------------------
# General Setup
# -----------------------------------------------------------------------------

.PHONY: all clean test

# -----------------------------------------------------------------------------
# Dot Files
# -----------------------------------------------------------------------------

# Transfer config files.
.PHONY: windows
windows:
	cd ./windows && make configuration

mac: unix profile
	cd ./unix/os/mac && make configuration

# Link config files, so that editing this repository changes the live config.
.PHONY: arch
arch: link

# Personal computers have IS_PERSONAL set to true.
PROFILE := $(if $(filter true,$(IS_PERSONAL)),config-personal,config-nonpersonal)

# Links (Arch)
# -----------------------------------------------------------------------------

# Only files are linked, never whole folders, so files that programs create stay
# out of this repository. Files that programs rewrite are copied instead, because
# rewriting can replace a link with a normal file.
STOW := stow --no-folding --ignore='mimeapps\.list' --ignore='user-dirs\..*' --ignore='gh/config\.yml'

# $(1): Stow action, such as --restow or --delete
define stow-all
	$(STOW) $(1) --dir=unix --target="$$HOME/.config" config
	$(STOW) $(1) --dir=unix --target="$$HOME/.config" $(PROFILE)
	$(STOW) $(1) --dir=unix/os/linux --target="$$HOME/.config" config
	$(STOW) $(1) --dir=unix --target="$$HOME/bin" scripts
endef

# Dead links to files that were deleted from this repository
DEAD_LINKS := find ~/.config ~/bin -xtype l -lname '*dotfiles/unix/*'

# The first pass changes nothing. It stops if a normal file is in the way.
.PHONY: link
link:
	mkdir -p ~/.config/gh ~/bin
	$(call stow-all,--simulate --restow)
	$(call stow-all,--restow)
	$(DEAD_LINKS) -delete
	cp unix/config/user-dirs.* ~/.config/
	test -e ~/.config/mimeapps.list || cp unix/os/linux/config/mimeapps.list ~/.config/
	test -e ~/.config/gh/config.yml || cp unix/config/gh/config.yml ~/.config/gh/

# Remove the links. The live config is then empty until files are copied back.
# Run this before changing IS_PERSONAL.
.PHONY: unlink
unlink:
	$(call stow-all,--delete)
	$(DEAD_LINKS) -delete

# Copies (Mac)
# -----------------------------------------------------------------------------

.PHONY: profile
profile:
	cp -a ./unix/$(PROFILE)/. ~/.config/

# Make should never assume that unix (the directory) is up to date
.PHONY: unix
unix:
	cp -a ./unix/config/. ~/.config/
	cp -a ./unix/scripts/. ~/bin/
