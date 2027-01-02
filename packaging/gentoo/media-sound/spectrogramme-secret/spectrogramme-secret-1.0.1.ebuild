# Copyright 2027 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

DESCRIPTION="Hide a picture or a text in the spectrogram of a sound, and bring it back"
HOMEPAGE="https://github.com/glime32/spectrogramme-secret"
SRC_URI="https://github.com/glime32/spectrogramme-secret/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

src_compile() {
	emake CC="$(tc-getCC)"
}

src_test() {
	emake CC="$(tc-getCC)" test
}

src_install() {
	dobin spectro
	dodoc README.md README.fr.md
}
