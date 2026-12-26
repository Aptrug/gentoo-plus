# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Tailscale VPN client and daemon (prebuilt binaries)"
HOMEPAGE="https://tailscale.com/"

MY_P="tailscale_${PV}_amd64"
SRC_URI="https://pkgs.tailscale.com/stable/${MY_P}.tgz"
S="${WORKDIR}/${MY_P}"

LICENSE="BSD"
SLOT="0"
KEYWORDS="amd64"
RESTRICT="mirror strip"

RDEPEND="!net-vpn/tailscale"

QA_PREBUILT="usr/bin/tailscale usr/bin/tailscaled"

src_install() {
	dobin tailscale tailscaled
}
