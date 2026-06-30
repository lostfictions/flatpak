FROM archlinux:latest

RUN pacman -Syu --noconfirm && \
    pacman -S --noconfirm base-devel git sudo

RUN useradd -m builder && \
    echo "builder ALL=(ALL) NOPASSWD: ALL" >> /etc/sudoers

USER builder
WORKDIR /home/builder

ARG AUR_PKG=libarchive-static

RUN git clone https://aur.archlinux.org/${AUR_PKG}.git && \
    cd ${AUR_PKG} && \
    KEYS=$(grep -oE "[A-F0-9]{40}" PKGBUILD | sort -u) && \
    if [ -n "$KEYS" ]; then gpg --keyserver hkps://keyserver.ubuntu.com --recv-keys $KEYS; fi && \
    makepkg -s --noconfirm

# Default command
CMD ["/bin/bash"]