# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit systemd

DESCRIPTION="Nginx Exporter for Prometheus"
HOMEPAGE="https://github.com/prometheus/nginx_exporter"
SRC_URI="https://github.com/prometheus/nginx_exporter/releases/download/v${PV}/nginx_exporter-${PV}.linux-amd64.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"
IUSE=""

DEPEND="
    acct-group/nginx_exporter
    acct-user/nginx_exporter
"
RDEPEND="
    acct-group/nginx_exporter
    acct-user/nginx_exporter
"

src_unpack() {
    default
}

src_install() {
    dobin "${S}/nginx_exporter"

    newinitd "${FILESDIR}/nginx_exporter.initd" nginx_exporter
    newconfd "${FILESDIR}/nginx_exporter.confd" nginx_exporter

    systemd_newunit "${FILESDIR}/nginx_exporter.service" nginx_exporter.service
}

pkg_postinst() {
    einfo "To enable stub_status, add to your nginx config:"
    einfo "  location /stub_status { stub_status on; allow 127.0.0.1; deny all; }"
    einfo "Default scrape target: http://localhost:9113/metrics"
}
