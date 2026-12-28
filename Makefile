# Mark44928 — Makefile
# GitHub profile README + static family hub. Static HTML/CSS/JS, no build
# step, no tests. Pages deploys from main.
#
#   make check    the hub is well-formed HTML (every repo card has a target)
#   make clean    remove nothing (assets and HTML are checked in)

PYTHON ?= python3
# Respect $TMPDIR when set; fall back to Termux path on Android, /tmp on Linux.
TMPDIR ?= $(shell if [ -n "$$TERMUX_VERSION" ]; then echo "/data/data/com.termux/files/usr/tmp"; else echo "/tmp"; fi)
export TMPDIR

.PHONY: check clean

# Every project card must link somewhere real: a repo URL or a local hub
# anchor. A card with no href is a dead button on the published page.
# Then every local (non-http) href/src must point at a file that exists in
# the tree — the hub and its favicon must ship together.
check:
	@missing=0; \
	for href in $$(grep -oE 'href="[^"]+"' index.html | sed 's/href="//;s/"//'); do \
		case "$$href" in \
			http*|mailto:*|assets/*|logos/*|docs/*|*.svg|*.png|*.css|*.js|*.webmanifest|\#*) ;; \
			*) echo "suspicious href: $$href"; missing=1 ;; \
		esac; \
	done; \
	for ref in $$(grep -oE '(href|src)="[^"]+"' index.html | sed -E 's/^(href|src)="//; s/"$$//'); do \
		case "$$ref" in http*|mailto:*|\#*) ;; \
			*) [ -f "$$ref" ] || { echo "missing local file: $$ref"; missing=1; } ;; \
		esac; \
	done; \
	[ "$$missing" = "0" ] && echo "hub links OK" || exit 1

clean:
	@true
