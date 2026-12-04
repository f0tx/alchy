# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Nginx Exporter for Prometheus"
HOMEPAGE="https://github.com/nginxinc/nginx-prometheus-exporter"
SRC_URI="https://github.com/nginxinc/nginx-prometheus-exporter/archive/refs/tags/v${PV}.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"
IUSE=""

S="${WORKDIR}/nginx-prometheus-exporter-${PV}"

DEPEND=""
RDEPEND=""

src_compile() {
    cd "${S}" || die
    go build -o nginx-prometheus-exporter . || die "go build failed"
}

src_install() {
    dobin nginx-prometheus-exporter

    newinitd "${FILESDIR}/nginx_exporter.initd" nginx_exporter
    newconfd "${FILESDIR}/nginx_exporter.confd" nginx_exporter
    systemd_newunit "${FILESDIR}/nginx_exporter.service" nginx_exporter.service
}

pkg_postinst() {
    einfo "To enable stub_status, add to your nginx config:"
    einfo "  location /stub_status { stub_status on; allow 127.0.0.1; deny all; }"
    einfo "Default scrape target: http://localhost:9113/metrics"
}
