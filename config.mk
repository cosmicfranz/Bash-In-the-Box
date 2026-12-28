## Bash-In-the-Box (BItBox)
## Copyright © 2026–2027 Francesco Napoleoni
##
## This file is part of “Bash-In-the-Box”.
##
## “Bash-In-the-Box” is free software: you can redistribute it and/or modify
## it under the terms of the GNU General Public License as published by the
## Free Software Foundation, either version 3 of the License, or (at your
## option) any later version.
##
## “Bash-In-the-Box” is distributed in the hope that it will be useful, but
## WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY
## or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
## more details.
##
## You should have received a copy of the GNU General Public License along with
## “Bash-In-the-Box”. If not, see <https://www.gnu.org/licenses/>.


########################################


# General informations
VENDOR := Francesco Napoleoni
NAME := Bash-In-the-Box
PACKAGE_NAME := bitbox
# PACKAGES := db ui
PACKAGES := unittest

# Installation paths
PREFIX := /usr/local
BINDIR := $(PREFIX)/bin
SBINDIR := $(PREFIX)/sbin
SYSCONFDIR := /etc
DATADIR := $(PREFIX)/share
DOCDIR := $(DATADIR)/doc
MANDIR := $(DATADIR)/man
LOCALSTATEDIR := /var
LOGDIR := $(LOCALSTATEDIR)/log
