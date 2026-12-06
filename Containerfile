ARG FEDORA_VERSION=45

FROM quay.io/fedora-ostree-desktops/silverblue:${FEDORA_VERSION}

RUN set -eux; \
    curl -fsSLo /tmp/rpmfusion-free.gpg \
      'https://rpmfusion.org/keys?action=AttachFile&do=get&target=RPM-GPG-KEY-rpmfusion-free-fedora-2020'; \
    curl -fsSLo /tmp/rpmfusion-nonfree.gpg \
      'https://rpmfusion.org/keys?action=AttachFile&do=get&target=RPM-GPG-KEY-rpmfusion-nonfree-fedora-2020'; \
    rpmkeys --import /tmp/rpmfusion-free.gpg /tmp/rpmfusion-nonfree.gpg; \
    rm -f /tmp/rpmfusion-*.gpg; \
    rpmkeys --list   # sanity check: ...D651FF2E and ...94843C65 present

ARG FEDORA_VERSION
ARG RPM_FUSION_FREE=https://download1.rpmfusion.org/free/fedora/rpmfusion-free-release-${FEDORA_VERSION}.noarch.rpm
ARG RPM_FUSION_NONFREE=https://download1.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-${FEDORA_VERSION}.noarch.rpm

RUN rpm-ostree install -y \
  ${RPM_FUSION_FREE} \
  ${RPM_FUSION_NONFREE}

RUN rpm-ostree install -y \
  emacs \
  chromium \
  keepassxc \
  openssl \
  wireguard-tools \
  yubikey-manager \
  pam-u2f \
  pamu2fcfg \
  gnome-shell-extension-blur-my-shell \
  gnome-shell-extension-appindicator \
  libva-utils \
  intel-gpu-tools

COPY rootfs/etc /etc
COPY rootfs/usr /usr

RUN ostree container commit
