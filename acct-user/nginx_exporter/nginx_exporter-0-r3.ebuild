# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="User for nginx_exporter"

SLOT="0"
KEYWORDS="~amd64"

acct-user=(${PN})
acct-user-options_${PN}="--ingroup ${PN} --home /var/lib/nginx_exporter"
