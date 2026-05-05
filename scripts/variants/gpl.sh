#!/bin/bash
set -e

export VARIANT="gpl"
export FF_CONFIGURE_LICENSE="--enable-gpl"
export LICENSE_FILE="COPYING.GPLv2"
export ENABLE_GPL_DEPS=true
