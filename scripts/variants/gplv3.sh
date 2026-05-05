#!/bin/bash
set -e

export VARIANT="gplv3"
export FF_CONFIGURE_LICENSE="--enable-gpl --enable-version3"
export LICENSE_FILE="COPYING.GPLv3"
export ENABLE_GPL_DEPS=true
